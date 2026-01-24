FROM elasticsearch:7.17.21

# 安装 IK 分词器插件
RUN bin/elasticsearch-plugin install --batch https://get.infini.cloud/elasticsearch/analysis-ik/7.17.21

# 暴露端口
EXPOSE 9200 9300
