Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839580;
	b=3dQpZbdMcDI4vmmkk0I/ah2HxuMtNYTE0cV5x4PlVzt9nmmxsMNGxOIlbe4glqigyAiE
	 SLIwd5rhuHETvMIR8g+LGfT1vZymkqGssPJI0uHcsiufymeIz9fbDpuV6Ux++joT+5z98
	 6zhWw7tvKXAT5D04hRGdBPnbCQE0n599Jk2OARu8g9xjBCDbGLSgyhiCuauTeglmK4aTn
	 K5H7Ir+FHvnbwVhuVvocUSnwN5IrDT73yojGvExAhlnTcVjh+3mHSprcq6n+LHu9+1UN/
	 6w0NzcXRIpa8QLC0DfugWU3S5uyy+ZjBS4RXVMjoD6sXucCCtndGfSQBZDRTCQ0Jt8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5J5IFES5Dd/fQtlcJpZ/rK/MUuWLgRnkE8y1kXWIDWI=;
	b=td996SZ+iWPUlVLXsSBgfMQuccXJqdr/D5M2kiwziXNClR5C79/5ccuSgkUQnAJacfyh
	 NqsA/YPMD5npY6xQZZaIF9l5E0b5mDuF7uvdmPg04m3x/ixOgEPN7gPB/DEUiTbXSoQSk
	 6dEPd2njUqJKzDv/HyhTP489uNWrZ6nIfQqyUmgvIM1XeXmTg9r1ZV2UfJ8sWp1jA5gBF
	 nHz7KRf2q1CJCLf0kk5Icla0fhlH7UVhQzXTNHTdF4nL0n1/yvqSKzcAeBWN/k33WMGgC
	 jp0xV8OgbKxKOQqt/D8Q+9enstp12Zh7WjuPaaPtlbB5cISk0ZnTeIIHlKCLBkTJctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TxjuMTQG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBA96072715
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBA96072715
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TxjuMTQG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1228984f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839578; x=1798444378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5J5IFES5Dd/fQtlcJpZ/rK/MUuWLgRnkE8y1kXWIDWI=;
        b=TxjuMTQGfVg7N1ONC6c5pk8FUeZOZNhaW0B30Vg5J80P3ldUMX9wD0tgGUbllWLAmo
         ZL+sh3CwlQOa/cxyHkwRRwWLsaH32+iAcVcUbsLDFzVwDdU5Rcf6ziWEsegPKBNPjCB/
         4SHlvOczBo9YuNoV8UEcn6/aClzdNVODtxvuXLEoRGg/5hcghXIbmcaDp78SQz3Vx7V7
         s7YaF/l+E2qdhn9iEztL5q5uC9etP9nPlnm1EVPT/bdHsBSTE0iS+Gttg/Fp0Mn7k3F5
         NDFjEyYmAriIjq6blzpkOP1WxHEfAPpSAj/YgboRNXEqjPfsgl0mvvErzScy6Ij6dRYq
         7Dsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839578; x=1798444378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5J5IFES5Dd/fQtlcJpZ/rK/MUuWLgRnkE8y1kXWIDWI=;
        b=BIznhraHtrEwdPgGyd549L0y64IJJGokF6YfKZjd/R609XYygUm6GiPI7chkIUJzfc
         YKhslGmjK+zMDsoiLj3PlMJnvY81N1eDSk7n9a2FKG+lpkzi206lBr8rxTLIuYDof6qw
         G3ZHKn5+QZqNbptP+svmaTDwYDC3sr3Apkcbl7hfnj42YWEA6koP4eIPrEZfToMR+BFy
         q5aLI3whxIWrxI2QKnZ87K5IXx8Mp8DEtT0FQDPEBRaaAozz9yYmGDqg6bXiMWTNc+T8
         IAlj08O1KhRI4mbyJ74qlHWV3+vGNwASZ4qEuE6PGNvNQjrFIDKc+/AGjHQ8xUcM8rcG
         Gwxg==
X-Forwarded-Encrypted: i=1; AL+hErGWis0pAdnRItB8RmD7CB0+EJfAvslI85kFeMnRxVF7gd4pTX3U1Ovrym5G2yiBzwl0EPSuQEQO2G3DGeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF542ACi6HtUlUuGNpxKpd45dNzyhagq7XQeMPD0AKcoIxYA4yx
	WsGtd9XXU2RiLt9p6r93ulPUdZqVrNDGVGieAVXr3S/qqR5IiUl1Gquq7Rqf63qtvcg=
X-Gm-Gg: AZFdTZefZhok6Mmb4ExVF0keeqy23bnwLcYTqJqhxhYqYTYy0hyu58y0SRF6dStmI9G
	JcLevFPd7wbaCrg6OFfHb7QEehG+cRGLxvlLRZr/dOGZBn7prKHay1hiw7kqtyXyOo20NEF3Qpf
	iaKlvaCiyPRUQ4uphnWe5IdYrexEZwirgw3ozL71zs9VfqDQU2UQzbPn/n/Ug5bwJWeiTdlIldw
	qxQdEkbUP5FarIr/AfGjzUuNvgT2jiFO36VvfrtzZnZ7hzQZPopfIXuTsPTfSxUDqVMN4yn/1Kr
	cZDuUdNZGw+eNoGOF3AfKMdZoFVyK2gnsPc70pwOiP5+MUJBJY//xI6/drTIuNNmYyGBvS69NG/
	A6aneoLRgj3RiRu8HB98MZCebpgv5cXQPsCUE/WpX4TJ+HbGVZhQZSpq8WhwzYqMocgdrw22++x
	+Ja8tNhHw7O3391kH54Nvfd3kS514zDRqfB5sO1hTVIl6rDZEpyDNUgKmTGLe2ACJZ62JMgwVrM
	UdOlcFjfHm9B4MZ7yiVz+BOM9/B50ebkziVDdhe+FFvKdUVkrtqKB6PqixANsOfDQrpn45W+YkH
	o5kmDuMap51XPY/Bz0m5SHhgeZCU//IH0P9x8OiNQngUEMjKPDGWJ3AoZFSKU2ewh2NsFXUe9Wf
	ty0g4tWl1JRncEuNuZqblyEuB30bG5loGe01TDj3tD7fhTYC8wg==
X-Received: by 2002:a05:6000:2485:b0:4ac:7595:6f68 with SMTP id ffacd0b85a97d-4eef6017d1amr8888948f8f.36.1797839578244;
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 46/64] ceph: fail async creates that get -EJUKEBOX after the submission
Date: Mon, 21 Dec 2026 08:51:51 +0100
Message-ID: <20261221075220.308494-47-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_async_create_cb() skips a request that completed with -EJUKEBOX,
as ceph_atomic_open() resubmits it synchronously.  But __do_request()
also fails an async request with -EJUKEBOX if it is forwarded or
kicked to an MDS that is not active or whose session is not open.
Then nobody resubmits it, and the inode published by
ceph_finish_async_create() keeps CEPH_I_ASYNC_CREATE.

If the submission fails with -EJUKEBOX, release the directory caps in
ceph_atomic_open() instead of running the callback, and fail the
create in the callback otherwise.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 7448de1a0cb4..b41783f91b49 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -638,9 +638,9 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
-	/* MDS changed -- caller must resubmit */
+	/* failed after the submission, nobody resubmits */
 	if (result == -EJUKEBOX)
-		goto out;
+		result = -EIO;
 
 	mapping_set_error(req->r_parent->i_mapping, result);
 
@@ -679,7 +679,6 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		pr_warn_client(cl, "no req->r_target_inode for 0x%llx\n",
 			       req->r_deleg_ino);
 	}
-out:
 	ceph_mdsc_release_dir_caps(req);
 }
 
@@ -1016,8 +1015,9 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
-				if (ceph_async_create_published(req))
-					ceph_async_create_cb(mdsc, req);
+				/* resubmitted synchronously below */
+				ceph_async_create_published(req);
+				ceph_mdsc_release_dir_caps(req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
-- 
2.53.0

