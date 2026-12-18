Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596739;
	b=Y2dsAin+uD/CVB74BNdVi11Nz9TcBmJatBZRRlM3UjKR/FGWr0WbQIGGmwVERWSbwleZ
	 sPqdbITmnXaAccm94kaUsDFQjsrVmkksCacq+SpVpiYSPvE4nkuX3B7IhcRgHsVDDOQ5e
	 sdjsrVA/KzZblzng8IUNk+znin6fo/EiUBG3nkbCO+lT6hO1nsBnziQJw5dlelF1oYLjF
	 LgQAnxlM+zlzu4i4Z8tJFdsYEbGDC+BoEW6XFzpzXE90E+SmQ8IMu+JcoieiErdxMVT+C
	 Lv3HrmuXuwvH6+anhXpZ8hvhqtAvSqUhW48LOO4W2e2ofGleuRa6o5xQjfUE2Uiy6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t8ntioKXMiVY+FXs158iPB73phzdzz4kIzQ/xJWsoNM=;
	b=sAr4cNUbTqeZ2T1Jq19Eas8Y+9R9UNqqyREYLlvSfdPCwpC6YETF8p0H/aqCE5H4lTpW
	 LTLa9NIlC5e1381fV0Dv1tVAkmlWdipQNZ9Fdbfj5Hs2YLXggkN2QX2ZnJ/tMYZtHG822
	 4QAP+06SJabyL+qeYvrbLoqEXjSG+SzwBhmU2A04BUbEJqVFq2xLFVv2CjA72trdRQUA7
	 m3BeEPLmYVAp4UGMCJNPGZADKihhT7RvQ9OckW9OipwVI9/9a37tdF7Xh165fQLkCa4qL
	 jprRpCLXPeGBu2FAt4bviE+ZsXEtG5mJpBtqK8RFdcWVc9O+55oXLdIrRLNgL9DmogA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Aq5nrfm9;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E95D60A2614
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E95D60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Aq5nrfm9
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so16910145e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596738; x=1798201538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8ntioKXMiVY+FXs158iPB73phzdzz4kIzQ/xJWsoNM=;
        b=Aq5nrfm9Ly1OlGqepRT95afgCFE+80V0DStwi908MVnHxnYfqa3X6v0Wc3KMHJzMMv
         h2kI8s/EkK7zfOLMmZYsPQGB1Bt1/w/WNiIvatFsSsMVOLV8zwzL8DbAg4Pl/Wll7sz+
         Hy3ulonzEeL28PdWJEMvKHEKf5dmquxKfeC1ubfTsD6tTqT8Lj0pEdYyMmBmemZuEOy5
         hoABG3NtZ1jA1JbpsLes7AFYDernjFIDQvE1ZasO2PqvACG+Cv/26C5bg4xPb3qJchL0
         w1mn6qJaQOAkATmzLYUDCftRCJN0Kh/UEcqjgCfynNjE2mGbgySh1dfBRU5nWgo9yodp
         2TGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596738; x=1798201538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8ntioKXMiVY+FXs158iPB73phzdzz4kIzQ/xJWsoNM=;
        b=ozUMQcpni+l3vcKaswa9s3BaPqaEJp7GahSLb7K0kWDjKsl5e2MYct3eJG5ytFdmct
         AQObIXYSA3tATger6GRnQ3GRYHmX+vHXXA13xOIWwp7tspjuwSfS64cILlvsrpOZr94D
         5aH09c5eDHKpRrvjCTNvAqkftt7ATvpffor/tHElXZMpnXwwbNALLzjK04ilStS78K1v
         WEklT2FHlmjvvY67+u+5vNELUNPpoCjYKfRTF4+zosbXTzzTAr5gRiNCcLYuAnP9cCv2
         dmcf/k+NIp52TEu7gzHX/fmfxMkWwD98lJNjY5obAByIPhkWfY8fO379rcATVB2SgyOl
         ZCOA==
X-Forwarded-Encrypted: i=1; AL+hErHJ4BszBd8nPfolEmOlDp+v/huB40ehUxS2ZVGmMuLY3a1Wk/Zs+/G/jIYoskTQDll3vBGcBxCIr/WqUlY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/HTVRnkG0ON+oGb+keB3/visAtuaewToQpKNzhdcEPA6D5jej
	AzPKzvvHlAEXq4cjZsOOJ/O+BmixCYm4fpc4EhkL+DClIT1vozS1PkUhE62TB+tqe4E=
X-Gm-Gg: AZFdTZcjG7jABex6NkZ2YQxM7JCLcHz8Jr4MI+MWNDRIUYt6oQucXTwcfSRrrJE33SH
	6MwQyGuR2F5tbnA/YX4x0w1MvBeRlWeJuxdAdofvtxB3tnKyyZ0MbSZ2tIXdpfZ8mnCnrqwevB2
	OGcc4qh64s8j0ZVv58iExjacIL71jLbfAPtLgDVJXxXsPkPjiGfNEGnS1wPboPbP7SeVMCRvfi3
	hudz4xsnag6v1PWTOAx51f21wNS8zTmTb/OS8B9lsXyWvbyWdkWDtUvyXGK6HQL9IakW0SWwOGX
	VLP0WNC9sjcWg5aCgZBstOFYAAHeW/Fr8w8h3P13pJ/2FltNPPt2I/gyFCkCJh2K2n0jOAChlYp
	wFBjI0xXwgmaP2kMleb0EllXrCygSDir4U3Y5RYHQgBt11TihSAqzLOKW36828Tt6X8sTMd+WDs
	AbhkzxVaRCJB4TaaNZIWV8xRizDkeu4TaxKbOudnj7BT6kLFJtR5pVI7MLycOxa7fogymxSXJLi
	ezDRHC0MN03S2rftbiSFKBvdDBN3NmTTTXjeI8mlPbmcUj74m4fksf3DRM/XnXy9owrM09uwyyU
	/OqMUsuiV0BfhAgjjECfYmNFrz3alh4WlW1ZKLoDNCzmjk1lp8cPvOBa/AAL4HaCSqLwgVrsU0L
	mb+72LQKelvYdiV7O6D2ar8uaQU6BVnNQ5ZNNA+iipNDmqCswVXY=
X-Received: by 2002:a05:600c:5246:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bd9dee9db5mr93852325e9.0.1797596737743;
        Fri, 18 Dec 2026 04:25:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:37 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 06/51] ceph: drop the pins of a request only if it took them
Date: Fri, 18 Dec 2026 13:24:40 +0100
Message-ID: <20261218122526.3429257-7-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_mdsc_submit_request() takes CEPH_CAP_PIN references to r_inode,
r_parent and r_old_dentry_dir, but ceph_mdsc_release_request() drops
them even if the request was never submitted, as when ceph_atomic_open(),
ceph_symlink() or __ceph_setattr() fail before the submission.  That
leaves i_pin_ref of these inodes off by one.

Remember that the request took the references, and drop them only
then.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 16 ++++++++++++----
 fs/ceph/mds_client.h |  1 +
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 5fe29c2b42dc..c0fb13250ab3 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1234,6 +1234,8 @@ void ceph_mdsc_release_request(struct kref *kref)
 	struct ceph_mds_request *req = container_of(kref,
 						    struct ceph_mds_request,
 						    r_kref);
+	bool pinned = test_bit(CEPH_MDS_R_PINNED, &req->r_req_flags);
+
 	ceph_mdsc_release_dir_caps_async(req);
 	destroy_reply_info(&req->r_reply_info);
 	if (req->r_request)
@@ -1241,11 +1243,15 @@ void ceph_mdsc_release_request(struct kref *kref)
 	if (req->r_reply)
 		ceph_msg_put(req->r_reply);
 	if (req->r_inode) {
-		ceph_put_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_inode),
+					  CEPH_CAP_PIN);
 		iput(req->r_inode);
 	}
 	if (req->r_parent) {
-		ceph_put_cap_refs(ceph_inode(req->r_parent), CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_parent),
+					  CEPH_CAP_PIN);
 		iput(req->r_parent);
 	}
 	iput(req->r_target_inode);
@@ -1261,8 +1267,9 @@ void ceph_mdsc_release_request(struct kref *kref)
 		 * changed between the dir mutex being dropped and
 		 * this request being freed.
 		 */
-		ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
-				  CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
+					  CEPH_CAP_PIN);
 		iput(req->r_old_dentry_dir);
 	}
 	kfree(req->r_path1);
@@ -4002,6 +4009,7 @@ int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc, struct inode *dir,
 	}
 
 	/* take CAP_PIN refs for r_inode, r_parent, r_old_dentry */
+	set_bit(CEPH_MDS_R_PINNED, &req->r_req_flags);
 	if (req->r_inode)
 		ceph_get_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
 	if (req->r_parent) {
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..030238d3e62e 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -361,6 +361,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC		(8) /* async request */
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
+#define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0

