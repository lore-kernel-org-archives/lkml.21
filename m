Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481694;
	b=4re8OY3QjYHSy6PqHAECl9+MEkqn4mmOGpUBi7OwSCO+hgv8ig2ilANxMNEDrdPN+skM
	 sgNMclduVLzW+krmeepHj/Sl7EaMRuFEkm5LmXtu2QfmT/ilAIwv3Y9UTM4rbl4/VB1oY
	 Aw76uFs68QQeOGN1ci9kuj797lbF2h/0ZO6Znmko8L5sQfLWqQ/34imiheoGAc4VqzhpB
	 6LHzivTElVVhzbn0fHgoSYspf+nO6ka+IG6Pd0j+dz9ieFaKPsj1XVTmosj3tisV6zasK
	 XlCh4LuazrVKqDPfiDCcWqPUyUvMHv0d6fBRfrnPqBqtwbfFoSry7OweRu7UjMenLEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3YaQQwgPDR4LYF3xJUZQlzYRwF+jZ03d34yK4FW4rsI=;
	b=uBJTZzuRMZ37DLQijI2FILy/eqJXMvf/nslfTKI6J6LEHKzuCY8H6YSRdCUkN2gpbj0W
	 1AW9+29sZ38ECqmKHZTavSfSaVyzdr4wW4Wb1fxo5yrBABtsp7UNq6v4rC3JYHthXcbA3
	 KY+69/DJqjvO86RVggZtY8SQg+zgv+pWtHmy+qvcbc5AjA51nSmzaJ9NQkX5CKXScFHSD
	 K0Yl4cFZBAhcu4vDF+b1c3csNre1x88MrA1bSpuJr9LHelWi3BdYMBG4vc793MItBMEjI
	 lmWZd5w1tlLTdck3ec7n0rpqPQLr67QaMlI0Y06vYxmEAxNg5K9COdJNDIp3KN4E/2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GWOk/RZ7";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E1B606A689
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E1B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWOk/RZ7
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so2689032eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796481693; x=1797086493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YaQQwgPDR4LYF3xJUZQlzYRwF+jZ03d34yK4FW4rsI=;
        b=GWOk/RZ7MlSGmlzhfHCwZ38xMWl0mnsXSrb/3zEwFkwEbm+WK7YbVknKGXzoGbIVZD
         42A8TFGUi7K+I6yFDWY0PJkPjKthb7XpxEP8vsXlhY3+RZORm+v+r7k0B84S41UvdBbY
         pUjQKIK28jpRLQSJq11eT+5AC4x4qCsf8ii98i0zCg8v1AQkRThSkd8xa59S21NAyulo
         GEGF7P7I0vryZJhQSgBtzomdaP+CS+FpOMPL3OMctPlQKj0vHzzc5/9Utxe5EYEoV3aJ
         czhbfYBzVhQhe2L0/2WJ7FyZT/keY/53a9X3S1MkDpMeu9D3tmOYOILUd6JfVdQAi60q
         D0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481693; x=1797086493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3YaQQwgPDR4LYF3xJUZQlzYRwF+jZ03d34yK4FW4rsI=;
        b=2LsZs+hVdKuHAbeg6glbiOPH8haEkoeGWXxHIaFQIDze4CCDhX/Zvyq0dDd0eSse7z
         jSFWMQdG3j5GS9AFANCcwy6QB90WTZsUjDxqexnrKAqhGoE1Ix/6BamQI2GIuec/i2VP
         OY7JBPsaitgR/c8BDX8iVnS1NegNK5AXCteKbjrpYfsOTEsZs2HF2LU5eOqizPV1l5+s
         HpO16VM2uYTfj6JSjKtMTodl2k9ow9tFV3G3W6h7OSKS+JsHSIqvq9J7ksdgcI2N9CQa
         FChzD8uNft3SdRTcIfjXRXFlZEj8mSzb9xkwxkgH34dDejKa/8u1mpDBxYCoV0qQQbY1
         agJQ==
X-Forwarded-Encrypted: i=1; AL+hErFpADfi/wnnjGBKXF2L2aN13cqxdF28tYh2z/Xul2GGg8JRV9iVvJ1SqX9F6noLyIviubnoYN/SUKaRpOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1dOwjNe4088EsUOLOn+T1vzboKMP/VJciP4u7DWXkDwRyam7n
	5QDHRpt/anTMu0EfcisKZj5RUnB3IqcnFZj0huhjsJwM33MMdQpYXFPP
X-Gm-Gg: AZFdTZdIkFDQi4HDYrtJGv+8dfAzlcWEV7mUIfG6gIhq/26wW8PLLXXhOmBFw4rUK7l
	+VvLrZImpGRMmfV5QlrjqVNu3qGj3mWACPXce78E0OO61RTDxg8fRe/W3ulvP91QA5Uq4NEksYO
	qj5YnJ4NMpv7gQA0Zwz61E3vrwUL3EsQQPex+izcnC6Y3C58u29AJULKQjVmOpPfaYh3ruSevOb
	QZWAE/Z6pKlfevWa7/HB7IJUnwtTf/5EG9f8BKRyM/2x6HKmrbWp+WzcJpx+nEF5OuUtfVxsyHD
	dNOpEWbAfRLZ/ZFwoaBhRv6GsJXFO8B12pnZD/b5firZwv1JpkpG+rjZe7zgMW3wllqmgj4fUjn
	GBhOL/hlGso+qd3heMBMJlxL9pnDQv1xEFFDk7u7hXJRIL8CupA12dqHTc7rznUf9pleUm7bG8O
	Bjh4LiOd5R8XnPS9FsXitRoDhKe8zwdDyNkNxLOER1cFnwtnguMxqscZxTClxpCPuyVKoo/eBPi
	y9ttKWjNlBCc0TS6u44pLgIR7dsXcqiCK9eNYRkmMewzbmmOcPyc2iBfmW9eiT682zfy0WR9mhx
	j7LrXrDYzrED4MUkcaSFQfgFUSdOjJluKZgsO7y4mOGjvM2UUqnhhGkbBvF1Mu+cueQu7OWwyqE
	iQsGPSi63FwEprjicFjkP66qryYgfQW9Fq3PbBH7o/G4Nx0NI5eaNj5zULhxikQi6LibLSL9Jpx
	GLM3sqWLXTHuCM69LNNueOjNnFjRGH9Uf/gtDGvUiWTXdwk7XRqA9TvVrhQOGKm8RdkytuBUxea
	HoP9lbUXX+lgdytuyCJ8RqYf7hCHcbXa9V5Vbq0V1WNognScgzIExc=
X-Received: by 2002:a05:693c:41d3:20b0:387:2e08:8085 with SMTP id 5a478bee46e88-387521f255bmr5713633eec.31.1796481693009;
        Sat, 05 Dec 2026 06:41:33 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm20149926eec.20.2026.12.05.06.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:41:32 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Jeffin Philip <jeffinphilip14@gmail.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] RDMA/iwpm: reject a port-mapper reply meant for another request type
Date: Sun,  6 Dec 2026 01:11:11 +1030
Message-Id: <20261205144111.8366-2-danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <20261205144111.8366-1-danjwade95@gmail.com>
References: <20261205144111.8366-1-danjwade95@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Requests are looked up by sequence number only, and req_buffer is a
void * that the two producers point at different types: a 48-byte
struct iwpm_dev_data from iwpm_register_pid(), a 516-byte struct
iwpm_sa_data from iwpm_add_mapping().

So an ADD_MAPPING reply to a REG_PID request copies 128 bytes to offset
128 of the 48-byte object, over another local of iw_cm_map(). The copy
only happens if the sockaddr family matches first. That family is read
from dev_name[]. So it takes a device whose name begins with those two
bytes, which needs CAP_NET_ADMIN to create.

Record the op each request expects and refuse a reply that does not
match.

Fixes: 30dc5e63d6a5 ("RDMA/core: Add support for iWARP Port Mapper user space service")
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---

Notes:
    Reproduced on the same kernel: an ADD_MAPPING reply to a REG_PID request is
    refused with "Request does not expect this reply" and the request then times
    out normally. The 1/2 test is unchanged by this patch.

 drivers/infiniband/core/iwpm_msg.c  | 24 ++++++++++++++++++++++--
 drivers/infiniband/core/iwpm_util.c |  4 +++-
 drivers/infiniband/core/iwpm_util.h |  4 +++-
 3 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/core/iwpm_msg.c b/drivers/infiniband/core/iwpm_msg.c
index d050aa0db30fb..1d77349db51e5 100644
--- a/drivers/infiniband/core/iwpm_msg.c
+++ b/drivers/infiniband/core/iwpm_msg.c
@@ -78,7 +78,9 @@ int iwpm_register_pid(struct iwpm_dev_data *pm_msg, u8 nl_client)
 		goto pid_query_error;
 	}
 	nlh->nlmsg_seq = iwpm_get_nlmsg_seq();
-	nlmsg_request = iwpm_get_nlmsg_request(nlh->nlmsg_seq, nl_client, GFP_KERNEL);
+	nlmsg_request = iwpm_get_nlmsg_request(nlh->nlmsg_seq,
+					       RDMA_NL_IWPM_REG_PID,
+					       nl_client, GFP_KERNEL);
 	if (!nlmsg_request) {
 		err_str = "Unable to allocate netlink request";
 		goto pid_query_error;
@@ -161,7 +163,9 @@ int iwpm_add_mapping(struct iwpm_sa_data *pm_msg, u8 nl_client)
 		goto add_mapping_error;
 	}
 	nlh->nlmsg_seq = iwpm_get_nlmsg_seq();
-	nlmsg_request = iwpm_get_nlmsg_request(nlh->nlmsg_seq, nl_client, GFP_KERNEL);
+	nlmsg_request = iwpm_get_nlmsg_request(nlh->nlmsg_seq,
+					       RDMA_NL_IWPM_ADD_MAPPING,
+					       nl_client, GFP_KERNEL);
 	if (!nlmsg_request) {
 		err_str = "Unable to allocate netlink request";
 		goto add_mapping_error;
@@ -246,6 +250,7 @@ int iwpm_add_and_query_mapping(struct iwpm_sa_data *pm_msg, u8 nl_client)
 	}
 	nlh->nlmsg_seq = iwpm_get_nlmsg_seq();
 	nlmsg_request = iwpm_get_nlmsg_request(nlh->nlmsg_seq,
+				RDMA_NL_IWPM_QUERY_MAPPING,
 				nl_client, GFP_KERNEL);
 	if (!nlmsg_request) {
 		err_str = "Unable to allocate netlink request";
@@ -404,6 +409,11 @@ int iwpm_register_pid_cb(struct sk_buff *skb, struct netlink_callback *cb)
 				 __func__, msg_seq);
 		return -EINVAL;
 	}
+	if (nlmsg_request->nl_op != RDMA_NL_IWPM_REG_PID) {
+		pr_info("%s: Request does not expect this reply\n", __func__);
+		kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
+		return -EINVAL;
+	}
 	pm_msg = nlmsg_request->req_buffer;
 	nl_client = nlmsg_request->nl_client;
 	dev_name = (char *)nla_data(nltb[IWPM_NLA_RREG_IBDEV_NAME]);
@@ -478,6 +488,11 @@ int iwpm_add_mapping_cb(struct sk_buff *skb, struct netlink_callback *cb)
 				 __func__, msg_seq);
 		return -EINVAL;
 	}
+	if (nlmsg_request->nl_op != RDMA_NL_IWPM_ADD_MAPPING) {
+		pr_info("%s: Request does not expect this reply\n", __func__);
+		kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
+		return -EINVAL;
+	}
 	pm_msg = nlmsg_request->req_buffer;
 	local_sockaddr = (struct sockaddr_storage *)
 			nla_data(nltb[IWPM_NLA_RMANAGE_ADDR]);
@@ -557,6 +572,11 @@ int iwpm_add_and_query_mapping_cb(struct sk_buff *skb,
 				 __func__, msg_seq);
 		return -EINVAL;
 	}
+	if (nlmsg_request->nl_op != RDMA_NL_IWPM_QUERY_MAPPING) {
+		pr_info("%s: Request does not expect this reply\n", __func__);
+		kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
+		return -EINVAL;
+	}
 	pm_msg = nlmsg_request->req_buffer;
 	local_sockaddr = (struct sockaddr_storage *)
 			nla_data(nltb[IWPM_NLA_RQUERY_LOCAL_ADDR]);
diff --git a/drivers/infiniband/core/iwpm_util.c b/drivers/infiniband/core/iwpm_util.c
index 639ea80373ea6..2b336e1781b33 100644
--- a/drivers/infiniband/core/iwpm_util.c
+++ b/drivers/infiniband/core/iwpm_util.c
@@ -305,7 +305,8 @@ int iwpm_get_remote_info(struct sockaddr_storage *mapped_loc_addr,
 }
 
 struct iwpm_nlmsg_request *iwpm_get_nlmsg_request(__u32 nlmsg_seq,
-					u8 nl_client, gfp_t gfp)
+					u16 nl_op, u8 nl_client,
+					gfp_t gfp)
 {
 	struct iwpm_nlmsg_request *nlmsg_request;
 	unsigned long flags;
@@ -316,6 +317,7 @@ struct iwpm_nlmsg_request *iwpm_get_nlmsg_request(__u32 nlmsg_seq,
 
 	kref_init(&nlmsg_request->kref);
 	nlmsg_request->nlmsg_seq = nlmsg_seq;
+	nlmsg_request->nl_op = nl_op;
 	nlmsg_request->nl_client = nl_client;
 	nlmsg_request->request_done = 0;
 	nlmsg_request->err_code = 0;
diff --git a/drivers/infiniband/core/iwpm_util.h b/drivers/infiniband/core/iwpm_util.h
index d6fc8402158a3..d612d0fc2c173 100644
--- a/drivers/infiniband/core/iwpm_util.h
+++ b/drivers/infiniband/core/iwpm_util.h
@@ -65,6 +65,7 @@ struct iwpm_nlmsg_request {
 	struct list_head    inprocess_list;
 	__u32               nlmsg_seq;
 	void                *req_buffer;
+	u16                 nl_op;
 	u8	            nl_client;
 	u8                  request_done;
 	u16                 err_code;
@@ -103,7 +104,8 @@ struct iwpm_admin_data {
  * otherwise returns NULL
  */
 struct iwpm_nlmsg_request *iwpm_get_nlmsg_request(__u32 nlmsg_seq,
-						u8 nl_client, gfp_t gfp);
+						u16 nl_op, u8 nl_client,
+						gfp_t gfp);
 
 /**
  * iwpm_free_nlmsg_request - Deallocate netlink message request
