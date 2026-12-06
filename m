Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796540267;
	b=VfFaZlZhZLaid8Zi2DGMO4vovRwPjfpVuQrk8RQM9fSxJuCm2Yn7UKBxXM1KcGNoM0RK
	 55O7NfTYSTXro9lNF1KxhoRJtqr+6DkBjsxcTWjDpp2YX1ip3db4swqnq+Ohi1CAleIIo
	 3T+nlBgXh5jcIR7J9YyE8WDk4FGNgadbKDbRiIzrJMkKdbY1NY9Jj48FUVIoLlIaOrjL8
	 M5RWc7T2UhLKR1tFF9XHLl2xiN8ioxfhlORtnp/LeOJEVydRFxCJRtn5CWxygy/aKhh6k
	 5UYK1tFe0NEvGhcsOG8g7EMzJi6Lakpw9cxriI4ussksn0uyep/v0wCortLIHQfVq6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OsmAdGT+R9Ftb0fl8SlFjuNH1DS0IjK3U785Vo3zeM8=;
	b=LuxFotEAuJB3CWGsYdUPBGpSI+laKQKmqAFj1wbyrdvkU4kFbMulkFJEp5kNbO927HSQ
	 VR4bh22CXyiiAvjePRI0RA9YUQJbOIEfOQgDyEwzaaur5pJZD/0XMgRUxD1PqSkWLlhk5
	 CHJICH2BasoHGSK9S41cssrIMD/9mXv+Fx2A9+UvdaD6Dylnkv2saN/TTfAiT27Qp5UR1
	 6uhy7w5h5JJa4CiiL5XN1kTZWFlxQWadOgEI9k36prSesupBzz9+0UFzbf3sJt6ZttET/
	 bTMRLqPit4DzUNx443XI+jYylMRZcEr8LjQqQHR4ujQKW5mlMLtVkkRcE/mbh4fpWwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AcmIS4pe;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E12B606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E12B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AcmIS4pe
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-18818daa3e7so2291561c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540266; x=1797145066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OsmAdGT+R9Ftb0fl8SlFjuNH1DS0IjK3U785Vo3zeM8=;
        b=AcmIS4pe1h2J14L+YCoHyDRxSLWO3V8wEvvJPvP8gil0QlaU0w++jDRsGDJ4KqvIVY
         RTIe55j3Qo8zVng+RZOhwf5uz0CMhkPGzf7HRAWiCmXbIyaXZUFAzA2Tz4SJiHFFz0DH
         t8FM5YYANiI7esu1qT9mtLuXi6TpZAu+JLe5put2HljXFY3rSHaZgZApcDNGBMXMj0yn
         UqwcwNYLMza+ills5nZ5nFHasBG6nJ4eBIZdha6GVlFj2z9IOnXCD7OPRciuO8Ko9bHb
         r7BNQbchmVSrZqKowwkP1L65Gnv4LtbDgEr3Zq6xkDPTlI7u3NOg5PslzDQZYE3DETJ3
         dO5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540266; x=1797145066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OsmAdGT+R9Ftb0fl8SlFjuNH1DS0IjK3U785Vo3zeM8=;
        b=lI9/ujejsWKmxLUChQZSYHvenEGt6YqNV0GrQLQva1easjBFNxJAaxfUIXhL/Ybsnc
         F0+M+q1KKz9tuVXsJuDf4w6PDT494G6d3R8KUtg1jY+JeTGiFu4NLIEnKjXhMEg/VuUe
         +hTmrIkvyPQBS8kZH5ewjQ8V/K0hPhVuvuMiCucP/BHgh443wWUUYa4v5FnQJiqxPLaf
         5/vPRYu4TxZit4YkHnZVre0WsivfMEpxkuiXsGlabsPWqatzpOpfWkx18Ti4WKxUySd9
         fis1RkMLoUyiFk4IUchS0HRpr2vEKcYSQVyED2ls5JrkA7W80XjPhplC4rbHQV5skxr7
         ONdQ==
X-Forwarded-Encrypted: i=1; AL+hErFRT8Pj4L6woZiP3MOpO35+LLTB/51GkAva2vKNNpO7oRyFPMjqcRrXAtiS+BZ+zhGt8szyPQg0xJhS/r0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+r4P5ce3FsvPdpbDAEohWFz5zGlLbI6HxIEQedUC288cbqkUql
	S9y6AP3ydzIxBC3M5xhbKfwjtdBit5u56EugW0RIrK72LT311fCXBRxA
X-Gm-Gg: AZFdTZf4Cx4UnFkM5l+x5iHk9t5oqoWSv5iHpIW02Za2YjyUwCGTQ6mT9Rhuy2D1paR
	jjBVBni91fSiH80u4wHHw/pNfMcaDZFGsQGd3UP9/0WM1HJG1WZf8kHFEP2hvl1UcFzvWf2Flu3
	jiXsDlIRjBv5TZg22PDEKj4lNKcvjDcEfM01GVn2k1/HcbydSezx6sVxGUpWClMchmciPqU7lfD
	9cy1737RK2U94i16l6aG7JQpyIpUyBGwwQGeocx+42IAgGzCSIdsN7B+MbcJIwPQFCzYNudtv4v
	qPaVDYwq00XqUaAvBT/aHZyMCqXbVT3ZRbi5nXh9K9ZgJAdYWEpD42lX5RGt/f3rNHU1zMn/xYZ
	93L1uS+iAxLZYQaB9ZBEaV6Ot/RCZXu3phccPN4RlYCuB3XdKpRhXCp8xhrO9b4mYxn9I9msDuz
	mQOA1QADWavIR35z8jxvrUVfHJyZ/73/ioxNeG8UuJeXAJKoqSr8D7o6Icp6kpbHFXP+vsqOg0S
	3gHrV8x9KhjUzVGtopTRh3PfmTZcI0T7zASi5yGVk+galgyJfeUMAA3ck9z8vzQEHZx42v/DyOU
	TAXncOyjBsc/kyyhsgE+Hhc4j2t2ODumYRtNDoeFIMpwztfc9+5DhSJ7kwNpy/ayGFwExD7U6sK
	S4SZktBsep3wN1CoS0CA9/vrCDZPa5WAVYN+DWLobtIETediC9POHIUauQKjGVE/iM/bNPcwYBN
	aKHHE93wxjg0cuzDXVAEkKQ/lT4WRwS9vdOGv9ZTiQZsuwoJT3JotK1ZHeEUNZ/eG7CNJGe0FTa
	x1lAEoAeVQeOwxNeLdNp8DvkVsbADS0TsSK45LVIJd9PUtMupntWiM=
X-Received: by 2002:a05:7022:b1d5:20b0:182:d0a8:d1a9 with SMTP id a92af1059eb24-1b5ceba919emr8335759c88.0.1796540265993;
        Sat, 05 Dec 2026 22:57:45 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm24830242c88.0.2026.12.05.22.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:57:45 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Jeffin Philip <jeffinphilip14@gmail.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] RDMA/iwpm: fix use-after-free of the netlink request object
Date: Sun,  6 Dec 2026 17:27:21 +1030
Message-Id: <20261206065723.147-2-danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <20261206065723.147-1-danjwade95@gmail.com>
References: <20261206065723.147-1-danjwade95@gmail.com>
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

iwpm_get_nlmsg_request() takes two references but only one is ever
dropped, so the request is never freed. It stays on iwpm_nlmsg_req_list
with req_buffer still pointing at iw_cm_map()'s stack frame.

The three producer error paths get rid of it by calling
iwpm_free_nlmsg_request() directly. That frees the object while a
netlink callback is still holding it, and the callback then calls up()
on the semaphore inside it.

A reply can quote the sequence number of a listen that has already
returned. That finds the stale request and reads through req_buffer
into another function's frame:

  BUG: KASAN: stack-out-of-bounds in iwpm_compare_sockaddr+0x1d5/0x1f0
  Read of size 2 at addr ffff888008227678 by task init/1
  CPU: 1 UID: 0 PID: 1 Comm: init Not tainted 7.4.0-rc3 #1 PREEMPT(lazy)
  Call Trace:
   <TASK>
   iwpm_compare_sockaddr+0x1d5/0x1f0
   iwpm_add_and_query_mapping_cb+0x1fb/0x680
   netlink_dump+0x48f/0x11a0
   __netlink_dump_start+0x652/0x8c0
   rdma_nl_rcv_msg+0x3ee/0x4e0
   rdma_nl_rcv_skb.constprop.0.isra.0+0x21d/0x370
   netlink_unicast+0x68f/0x940
   netlink_sendmsg+0x810/0xf20
   __sys_sendto+0x337/0x390
   __x64_sys_sendto+0xdb/0x1b0
   do_syscall_64+0xdf/0x4c0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>
  This frame has 1 object:
   [32, 88) 'nltb'

Take one reference. Look the request up with kref_get_unless_zero() and
release it with kref_put() on every path. Wake the waiter before the
callback drops its reference.

Reported-by: Shuangpeng Bai <shuangpeng.kernel@gmail.com>
Closes: https://lore.kernel.org/all/20261105233640.1667884-1-shuangpeng.kernel@gmail.com/
Fixes: 30dc5e63d6a5 ("RDMA/core: Add support for iWARP Port Mapper user space service")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---

Notes:
    v2: unchanged from v1.
    
    Reproduced on v7.4-rc3 with CONFIG_RDMA_SIW and KASAN, on an unmodified kernel
    with no inserted delay and no error injection. Before the patch four completed
    requests were still findable and the stale lookup tripped KASAN; after it all
    twelve probes report no matching request and KASAN is silent.

 drivers/infiniband/core/iwpm_msg.c  | 22 +++++++++++-----------
 drivers/infiniband/core/iwpm_util.c |  5 ++---
 2 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/infiniband/core/iwpm_msg.c b/drivers/infiniband/core/iwpm_msg.c
index 1b10f2973ad9d..d050aa0db30fb 100644
--- a/drivers/infiniband/core/iwpm_msg.c
+++ b/drivers/infiniband/core/iwpm_msg.c
@@ -122,7 +122,7 @@ int iwpm_register_pid(struct iwpm_dev_data *pm_msg, u8 nl_client)
 	pr_info("%s: %s (client = %u)\n", __func__, err_str, nl_client);
 	dev_kfree_skb(skb);
 	if (nlmsg_request)
-		iwpm_free_nlmsg_request(&nlmsg_request->kref);
+		kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	return ret;
 }
 
@@ -207,7 +207,7 @@ int iwpm_add_mapping(struct iwpm_sa_data *pm_msg, u8 nl_client)
 add_mapping_error_nowarn:
 	dev_kfree_skb(skb);
 	if (nlmsg_request)
-		iwpm_free_nlmsg_request(&nlmsg_request->kref);
+		kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	return ret;
 }
 
@@ -296,7 +296,7 @@ int iwpm_add_and_query_mapping(struct iwpm_sa_data *pm_msg, u8 nl_client)
 query_mapping_error_nowarn:
 	dev_kfree_skb(skb);
 	if (nlmsg_request)
-		iwpm_free_nlmsg_request(&nlmsg_request->kref);
+		kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	return ret;
 }
 
@@ -431,10 +431,10 @@ int iwpm_register_pid_cb(struct sk_buff *skb, struct netlink_callback *cb)
 	iwpm_set_registration(nl_client, IWPM_REG_VALID);
 register_pid_response_exit:
 	nlmsg_request->request_done = 1;
-	/* always for found nlmsg_request */
-	kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	barrier();
 	up(&nlmsg_request->sem);
+	/* always for found nlmsg_request */
+	kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	return 0;
 }
 
@@ -503,10 +503,10 @@ int iwpm_add_mapping_cb(struct sk_buff *skb, struct netlink_callback *cb)
 
 add_mapping_response_exit:
 	nlmsg_request->request_done = 1;
-	/* always for found request */
-	kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	barrier();
 	up(&nlmsg_request->sem);
+	/* always for found request */
+	kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	return 0;
 }
 
@@ -601,10 +601,10 @@ int iwpm_add_and_query_mapping_cb(struct sk_buff *skb,
 			"query_mapping: Mapped remote sockaddr:");
 query_mapping_response_exit:
 	nlmsg_request->request_done = 1;
-	/* always for found request */
-	kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	barrier();
 	up(&nlmsg_request->sem);
+	/* always for found request */
+	kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	return 0;
 }
 
@@ -800,10 +800,10 @@ int iwpm_mapping_error_cb(struct sk_buff *skb, struct netlink_callback *cb)
 	atomic_set(&echo_nlmsg_seq, cb->nlh->nlmsg_seq);
 	nlmsg_request->err_code = err_code;
 	nlmsg_request->request_done = 1;
-	/* always for found request */
-	kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	barrier();
 	up(&nlmsg_request->sem);
+	/* always for found request */
+	kref_put(&nlmsg_request->kref, iwpm_free_nlmsg_request);
 	return 0;
 }
 
diff --git a/drivers/infiniband/core/iwpm_util.c b/drivers/infiniband/core/iwpm_util.c
index 51af8c1c49f9e..639ea80373ea6 100644
--- a/drivers/infiniband/core/iwpm_util.c
+++ b/drivers/infiniband/core/iwpm_util.c
@@ -315,7 +315,6 @@ struct iwpm_nlmsg_request *iwpm_get_nlmsg_request(__u32 nlmsg_seq,
 		return NULL;
 
 	kref_init(&nlmsg_request->kref);
-	kref_get(&nlmsg_request->kref);
 	nlmsg_request->nlmsg_seq = nlmsg_seq;
 	nlmsg_request->nl_client = nl_client;
 	nlmsg_request->request_done = 0;
@@ -357,8 +356,8 @@ struct iwpm_nlmsg_request *iwpm_find_nlmsg_request(__u32 echo_seq)
 	list_for_each_entry(nlmsg_request, &iwpm_nlmsg_req_list,
 			    inprocess_list) {
 		if (nlmsg_request->nlmsg_seq == echo_seq) {
-			found_request = nlmsg_request;
-			kref_get(&nlmsg_request->kref);
+			if (kref_get_unless_zero(&nlmsg_request->kref))
+				found_request = nlmsg_request;
 			break;
 		}
 	}
