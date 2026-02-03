#include <iostream>
#include <string>
#include <vector>

class DownloadItem {
public:
    std::string name;
    std::string url;
    std::string status;
    
    DownloadItem(const std::string& itemName, const std::string& itemUrl)
        : name(itemName), url(itemUrl), status("Pending") {}
};

class RobloxDownloadGUI {
private:
    std::vector<DownloadItem> downloadQueue;
    
public:
    void addDownload(const std::string& name, const std::string& url) {
        downloadQueue.emplace_back(name, url);
        std::cout << "Added: " << name << std::endl;
    }
    
    void startDownload(size_t index) {
        if (index < downloadQueue.size()) {
            downloadQueue[index].status = "Downloading";
            std::cout << "Downloading: " << downloadQueue[index].name << std::endl;
            // Add your download logic here
        }
    }
    
    void displayQueue() {
        std::cout << "\n=== Download Queue ===" << std::endl;
        for (size_t i = 0; i < downloadQueue.size(); i++) {
            std::cout << i << ". " << downloadQueue[i].name 
                      << " [" << downloadQueue[i].status << "]" << std::endl;
        }
    }
    
    void removeDownload(size_t index) {
        if (index < downloadQueue.size()) {
            downloadQueue.erase(downloadQueue.begin() + index);
        }
    }
};

int main() {
    RobloxDownloadGUI gui;
    gui.addDownload("Model Pack", "https://example.com/model.rbxm");
    gui.addDownload("Texture Set", "https://example.com/texture.png");
    gui.displayQueue();
    
    return 0;
}