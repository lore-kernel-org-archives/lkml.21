Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839590;
	b=eUckYmUJ5+7sb4UIvi5pO7dCJUNu3quklwWRhSIXXxYMgW7sHD1cgNf0zFe+jEJt0Syl
	 lHc+3CJUL4ezo6F7JFlX0JQ2NZvGcrWlz1+8DziL04k+45lw1gvaWf17IqgMZFdravGt/
	 09WX2CZDgpvguYz+Iwjtthq0BhwgtTBN1NMROa+FG1jx0I2FndnH0ooLPEYQV+mB3ILc+
	 7Brv2ZFcgxPCf87lCEoPPAkjubS/ZnYoUqlt+Ai30eUo98tJEg0IWykShUuCgv03kRCDb
	 bktKIN3i1JnG+Z57XoOv/NbgLcYk7LPm9/j3Cebadw2TY+z1oBj6C5q6PprkQACVBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmxZe3ohHbmsHFHgok+u4XO3E464AF+1ORBEfC1JKgA=;
	b=dEJmireS17qlzYSVWR1OOiLBt5oUOSQVoeIdPPGh9593YU98JVPp0RDFlslRq2SW6WGI
	 FJ+Lp34M6TvxVMaLCgDBOrHbX2yGkxwbe+6ualT4pxm9eoQhcCgpNJdgI9aMCGLTYwkei
	 A0L+0mfdpIMkI7ongm4ayxjQs2d2PGuNB1FmvOGZIsDSpndIT3fdMirxCchHET6MCVIUV
	 EPkMOULbazp7jiLlovq+yBVRiAK6l0ZEEf8LO+f40xmsOV/Tx6czYnXyy9DRHv2qg4WAs
	 4ey7D7j0PJJypJmGbeXGBQW1YzVCl1GfOJk+nsah48abyxt/TG/AYw5jIMzWZDNko+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="XSXr/KWp";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A966076B42
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A966076B42
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XSXr/KWp
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so683875f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839589; x=1798444389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmxZe3ohHbmsHFHgok+u4XO3E464AF+1ORBEfC1JKgA=;
        b=XSXr/KWpP1uFYW133p5+ghy1GCo9fcV7EH9PQvEHhpuczJoux7uDD/JhxccJ3mX6ej
         4XOXC8xte2Z6ldveRY36ToCNA4jnsKu+NqLdfL2Jt+GUQCNWfhFxLHTVihW2IkwfUPTA
         aF4cGqXApGxcfu8gQthWTXd5bGNd7vUUoqLlLQqTM2mwP5/rcGArAkVei2JxsPfjyAuU
         VDR+QDKjZKy74eXt/hCOMjO4RJHr6A4hWYCtKRWQVgLioyZ++hxr93OMbvZztjtI9jyT
         L7QNwdfv297RbcaKGl88Ya/t9jGeSQ4I62XrNz5An/7/08zGwdLV2AyKlonUHwZDzMoX
         Q+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839589; x=1798444389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmxZe3ohHbmsHFHgok+u4XO3E464AF+1ORBEfC1JKgA=;
        b=j4S+oXkRxdfVQRB3dkiMCtnBKW49it9zlSE44n9qjyyVm8VE5YBsr7TH97j9E66NQa
         q5YNGtJTwp1qV2VpQgiuBgEEYFIwsGSaSSIcazO5qBK2gartGwgKil+BwMpK1odXGBYu
         /5SIDmU+b/krNk2Y9Fbz+FpubkP6v59vZ5Y0iaNpjGCCiP9DkY6FExzhOBewuDMcBc1S
         Gl6nqa0zYD1YoNURcT0w7rGjPBVdBwNe3T2WXkv9RsH3Y3fNj+r8ce1QviIo3OYu2uPz
         3a8+FfS7OyXpwVfaBbUKaJatTpPfo3trHl1E1FemmHzJd+2aGnpC0PKJKiFA5VA/wvJw
         QYUQ==
X-Forwarded-Encrypted: i=1; AL+hErHlrI78gRDsUdvrGYgfGQyFtwq5PqE0rovThaIFpQxD/tQGBRGfVh0g6dA7tlefQWwCIqmwBWxNPYe0/NA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpyA0QEcyFhfxbBIHuvuvPA3PwB9S3huUBhXp9zCvzvTrWz2fW
	vdZLlfL0tnu15AywsUDdT19Ueg0ApFoulihmccaPVq5qtGCU3tLGEwbsI2z5HXF0gc8=
X-Gm-Gg: AZFdTZeRQTJrhVA+wkMh5jOm5aVNl1jLatMwCYLNXUKdqejRtAOO2qHiXwZawk2Cjyb
	j3LXanGAM1bapiBCeW/VeuWwyXbc9pv8Bg/0SVis29lG2Iq5E7CVJCrwIF3tc/7tlnMBkbEZYgX
	hoVKjzgF0NTDOLiHjxM15GZwd8JZUS2xwLxwd5CzOPJ0eSgB25E8uuIbyYwfF8z9Wsq1vkf0ylz
	b7zo8HOLFYTIMLvsV+Ihb/OM7VTAnADzaqAQS+EDt0wAvOIW9TcmAvzwB6utlcWMGB18HoYFtJh
	W9qrwJdlcCKB93JGh7QF0E23eYStAjggUSuojKI/gcVlZ5d24OxsHJZHMTDTyWbu+L06FwW1Kbb
	+azLaX6PcK10RzehQ79LIsnGoqmxbajhO0x57wRxWUvg7oUFsI/5rFvUHVzLr8eufo2b+78AGoP
	wI+yDwoKwUDk7TdFe0Nifvwd56Fd78KCGv1uYZUMfOqsitzEAtfhgDDEk8v9udx5oblEgH+FlMJ
	S/NozC6UPyes0/WLMTWxw40Qqpzfd/nktKhORD8gEjiPV83Z7qCLSOdimJXjI66rrMqnCKm0rvO
	AAI6TbLDDpWsLGY42fPLFDNVdGoRZpUqCF9jk2a0GolV5nlmX8ZaoyHy0nE8n5sSovkVU9xo8QZ
	ekLOOVsVnCisEBql29VRH7INe6lZFItjWy4UludJ++qHqGDiSUyo=
X-Received: by 2002:a5d:5d11:0:b0:4dd:4e9b:95fb with SMTP id ffacd0b85a97d-4eee3f6db0emr10116906f8f.53.1797839588902;
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 61/64] ceph: check the trace length of snap messages
Date: Mon, 21 Dec 2026 08:52:06 +0100
Message-ID: <20261221075220.308494-62-max.kellermann@ionos.com>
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
index 9287759b5c75..2f1e5ed4a9d7 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1046,7 +1046,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1072,7 +1072,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1088,6 +1088,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   fence);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto fence;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

