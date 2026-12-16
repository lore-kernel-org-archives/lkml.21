Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441166;
	b=wUuvLNMKh4UZ/8aDkm6WknMVY3Ph3ZifVZzhJOqNex/40qi9BbKcLKpiVF51XL24Ybuo
	 TPKtHjZEEh+Ujcs/gk3hZVWQSZrKlhForMKX9Jnhnckna/D9mrke/zNaIWCu1yRoICMQJ
	 du3/6iJK8LFACgFmEKDy0L1n6ggcSdqsExAmXJ1Pr1w9wivtUsGm1pCsL6aZQI797zEMR
	 6aVIDFpMtpyRtOvY1TABMcdhwxmdawBPYdVAY5zDCMIi0W/OYRyVmkmgmDvbNRdk9n6mf
	 Egc2fr6QVsSwXqVASyERniJcF3M8IzWtV+ys5D7ZkOdGj8RwpjSW+o7D4SamyH9n/+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tFDyuoYbmYC/Elb0ym14mZ7EFZx/pkS6GfSLeuQhMHQ=;
	b=W3POauHNAc4VxilCOq2/m2SMDdpHv0puJkAYeIQw3nfsu+q3X83oVp6xI5pxZ9TsLRnA
	 FZl2DUwr/Yp9ktXbHekKjLjAiNaufFGRaVwQZZFOZ9is4j1Ygu6zy6Bkc4yWMcrddmZoa
	 SZn1MRMSeh9vbmHgKpSIEi5vStVNxmIR9GlMr74hiT7dCcr+b86iVpllTICBRpu5MYMOk
	 DqydDiFhpim2ZrLJYBZL7INLCiyBbl2o257FS3yY1NEduYq0m3uFgGGkZCe9Mp8KA2nNw
	 jfYmdKZ3ufXaba/6rphywaq6C63U4/q7XuPe2+bIoCom0sWrY7Q99XDIqjSb9llMq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c2QAuu++;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5E560A6F65
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5E560A6F65
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c2QAuu++
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1396472f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441164; x=1798045964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFDyuoYbmYC/Elb0ym14mZ7EFZx/pkS6GfSLeuQhMHQ=;
        b=c2QAuu++QCn698S6yZQNiuZH5BzMlPpwpn5smePvJdhkPxtfkWIzIBX42clHjrdPOy
         /DqvuRSGKKukV2P1w9VR87OdNlElE4UwaqidgvVfm/V+3rPjntU1ga+0EfIYE0T96eUV
         h4oP4YElTp75/Rz0cCEOA4gHbzT/svBDVBWnARkTyxEIkY3b0jskxGxBgC/judydk8P8
         U9xSESaO1Vmy8iZ46NmKtuS4vh8aeBiJWUglINA+UjT58tKnQedazNt5Yy73R/0e8z4r
         Wu5ZJer+283GNyyPu9xSxOxPs2vTWRaTRKao3ekswSnBK6OsELMkt8KOch0DfcWcxmlp
         nAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441164; x=1798045964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFDyuoYbmYC/Elb0ym14mZ7EFZx/pkS6GfSLeuQhMHQ=;
        b=lPqjuuY9O8t4oPnxPBVi6gsGNZEYb/FpgVGJdmDA3zVbA6RxAmCOLLhiU2y7w9LBze
         9EXnjwrOoKm/V0UdSFgqzAGlYqBR02wNiYC9Es+/LwHzXvv+JCCi35eMd0IUJWFbY3zP
         qQSm9SqNcx7jOiiXGKbiLBH+J1FZ+75lQ+cZ2DPcv4/I+O7TWtTVO/sWRSWPrMWdxu6m
         mvXhOKBJHTEHeTVaMpZsHoZUc3kfAfFF+KAcbA1Zcb2i/Egde0/OJTR1QL8f+rwk6upC
         xMJ6bZC30f4aXJGajStg5viuu6/LQJkzv932Qjl7FcCFDSdfIElIVlQZGGUPbM3xyfHE
         pBnA==
X-Forwarded-Encrypted: i=1; AL+hErGUpocwOsyQVJlk5vJR+5wJYtLoNEwtUktbIHCKd1RGkNExa2w2omdBP2Vm4X/HXXLbeXfEDZz0tjPrNLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG43FfRLY3GePahixZrALMPM+FbAiUtM5WZIdWeJ35iC8dYpUuQ
	ysQh4glpXQ4HBUd1hV3lwJoMrjGBIqKugHkuAzR8JDA7YYJw+k1vR0riafmNR2tsAfY=
X-Gm-Gg: AZFdTZcUyPWeBh4oKu6vui/QKLIPo82Y4ARPVVY0x+NkwdouX8zL96LEBT89iq9qCJL
	pMipjci9bUVPY7mQCQkbjqQD5XnW5oq1PBFGD1ynxnXYI3u3lbibgVPErLzce81492u7pMgaOiH
	QLBxf1hVnehVlrI+lzCnwZzAjm9FD6LqJO8N4YR6hPYK+HtzCj1ag3M4Upo3F0rZshibPHS7mOg
	Cq09lMs30KekyRwi6JPd2mrw7TOAIRdW6XkGyA46b6DIpC6vF1UBSgj0HXtq5dM3R3WgOJrE0Za
	wuiusHYmqUtEp1s00Uz+rMwz/RY5TII0fS3f0k+YKz2jNMOuSxRTo77GY5cQec1V0frQDRTuVoX
	KbtUGNGxjUAFGKGcdv6CkRKxVbEdc3boPIcrlAVaQnPboH4PoFUZ0tudCgRUEKqfaJKCBOB3jZo
	OgfT24MjCEiG0PTCeavt04burSfxSWm9iK8Y4a1GsUkhYy/G/QE+8IEBlHyOWE+w8Pyte8Zg66e
	4D+bIhHhc+sEyOzCViloIYAWHhABGwfgLCFf6IrQLc45qCMjWBdlpzBXj6+mXIUpEJsCihF8Ar/
	4EjbXUOe+8G2pTlfZm0Y8F3X8ADZnIoNHMzLe0E8aRdQdaYIBcSHX1wScV1+w13ZlAVGKGja2uM
	LfALngjdLQFmcg1h2lHBRIHHL/VGCr9GJkdnUos4R7qbiFsRRYzQ=
X-Received: by 2002:a05:600c:6209:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bd92d3d67cmr63518335e9.12.1797441164322;
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 13/16] ceph: check the trace length of snap messages
Date: Wed, 16 Dec 2026 18:12:21 +0100
Message-ID: <20261216171224.1546604-14-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

ceph_handle_snap() ignores the trace length in the message header and
parses realm records up to the end of the message.  A message that is
cut short between two realm records is therefore applied in part
without an error, e.g. without the realms of some ancestors, and the
client is not fenced.

Check that the trace fills the rest of the message, as the MDS encodes
it (its own decoder asserts this), and fence the client if not.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 7374ae8d70f4..e71843704536 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1038,7 +1038,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1064,7 +1064,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1080,6 +1080,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   bad_lists);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto bad_lists;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

