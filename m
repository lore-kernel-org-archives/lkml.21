Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596747;
	b=j5R/EqTRjW+e9QRc3c1CjODYTFuu3K5/rN6z/8io56Xpn6Qa/XvEQw8QD4E81qmfmx5z
	 kHJHnmhZTpZI2iifqsNK/7GmpNF0vqJtbG027JXIkUSbPMYPzDD4lxr21bJmh5e45dKrH
	 OD3N9/vwYt5ewxWcX/jLTuI59eq+NZWZsaUKR3h0DMCu44nIfyo2ReKZf4/RJE2AM6VQW
	 DW76yPZjHXiJLaAWHq0Oi3AD+ok+zPXgSRGJ+V3eGcgBQ8RW8+2xxTbx2i8GWQF8kYP0s
	 yKWX4Nyab8YsEqPnHK6yMUJc5HFrYd6vFGzJIY6NPvmFyG0clIcYgbAmKdkGwJ1ZQZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nXnBM4m7egFiff4ja5fmrcoYoSEGxAFHHc/a5mb0q4=;
	b=E7wUGUy3/djYBIL6k3qVqF2OAP2fXPdoO4A66Ppcuw6KfA598myRrej2b3ehBljH8Y3t
	 +ioyGqFVWNaBM58spodzEwe6BrsajfRXvpGgMzDXSWHxAle7J1VWEa9+4oAHyhnTV+KtV
	 hqVCcoXa/Cq9hKjN/cLleCg/j8B6C10NTL5gsU++zQPenNsUoZYbaNlAFyPh/2eWDoVvJ
	 JdCLdafdM1bIDpmXGBLkSxIH67tDCwYqo7/7f/9HMhDlkmCBQb+FhBpL61YviqgwjO0Kw
	 UgqhMuuImGcqbky7zMoqlWl97McAdOlVcgomXQ0GNkVb7fRmhOkKzzaJZfCGQE/QNIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=b4ddZPl+;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4304760A6F56
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4304760A6F56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=b4ddZPl+
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so11316565e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596745; x=1798201545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nXnBM4m7egFiff4ja5fmrcoYoSEGxAFHHc/a5mb0q4=;
        b=b4ddZPl+AIsJdTOUDNnunscwFGDnoVYbEQGkMaWLdfejWjIVLpx6dEPqXxh1RcNuAG
         ohKVesx1DL53puLdp9NjhOQPq88iyLJD2G5RgzND+SC6IczUyy+PmNTUFFW8zghk38nE
         aJRSpN7FiUTQUBMzIQvgHCNS24puTOfRFn/xCZlOMlCYFzjHUVwZuua4ZIjIknrfFZba
         R5+b6nNG9a47I+k4whsBduIdxd9CLd1wMEOxHDwiggxDP9YsSFVotQvyiGw5QMot8/RC
         vaEqH+YZEc8auqqRfJI7ueqRqknKoa7SfxAppcUWIykkctZamL1TElWysPHzyX+x+aad
         Z+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596745; x=1798201545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nXnBM4m7egFiff4ja5fmrcoYoSEGxAFHHc/a5mb0q4=;
        b=FrrmeHRJhHOvjjHql7mFnOrbZmCREdeFpSJ3aw8teZabTB4Spo3B4Qp7vBT83LCRaB
         JWCWcTruMwO9YQkVPGXlD1p46ge/iMisrBvV8oR/5bhz6WZt0qDFWVFb0PgPVowa8SMe
         3rxCsxPA/9oSSNtwGRgGbRjHOtX2BnsDAwSiNKATeVzWuFTeh2aGNdAr4qXTYh20LeGj
         uAUgfqeBY+7sslGV4lMQl3+psxKS/6+KeN4bvsXf4sDPqS4h4JXn6+Skew+Yrhj74EZs
         U7uL0yx64kXZoOC+VMYHAQ+DkUYhlI34f8lm8KpS/vFSPSFBHwHLp2Ht13n2xI0TjAWp
         sHlA==
X-Forwarded-Encrypted: i=1; AL+hErFS2tQQl5PxEomR95Yd6XymeYEwmcnFYR/OpSA3a2BODMOPoDvmvYShvbK5nMu7CrjQBp7rxbgvtdwa+b8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkvWTuyOONg8xKMAt5FURNRHKmuya5ORv08Uz4ct9xDWWsU28m
	ZmJs4291f6l9FR+0wWQapeh10b2AgTMe0M5/2L/nHCn/qdUpZVzteHk/oPrBM9DnG2s=
X-Gm-Gg: AZFdTZcJQRwgqY31cR4rkmPfUPZd2UeLrPppfrGmPOzC6oKlNm8OB8+zWPDxZ2X1zOA
	j4296EeAIFLu35/gst1/ceYs/IPpUsjFWNurEcIDGJy0mhF7q+OlKQCkyV3bQmbN+JL0jSiqISY
	NMZBV2OseOk5j00G8xvszeS/FcMHY24B4VtHrmDBpEGgBpMvsj0ZTT9tCveQwalLHT9yMr8ef8j
	vEnq0v8748iB7fUSgbH8FEhcXlKsrkc/90tdCEtMMU8rnuYwaogzriF/DizBPB5FgkEBwp58Azm
	Z1vpSVagUmSgKP9yrRxXCKz6yRJJlx9cKEzKgWFzYuq54dwnX3gS6HZ2qpfxSXvQK7KBxgvg/1i
	xhWwDjJUbHTW6yfUA2CCvR09Oo2UQiLb1O53Rm/fTPVR8OjzTjO3iPfbPI9iOiwF7fY1aE92dKC
	2cr+zkc93Qw8EK3JvFKJkVHIa5NXINWUomM44MkL/6rnZTP6VyNxd4+v/i5YwECyBmRVgwOatDl
	65W14q4nqnQxebvElbMZbo7Q8ogh83dWPDIqVUMx3Sc41+g0yEGRk8azyEWLrRP8EUCbJWPASHg
	fbuSgiiJv8ehnRBeWKYNf4r+Xynl5o6X8GcZRTqINVs2YmpniDI6bp+89P4hLuehyyaolfrNdl8
	6yS2KGir/JEwSU8avl9w1ZDZbbQ3lLKrI9nv+70PQablgPt0EkIE=
X-Received: by 2002:a05:600c:4f46:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd9e069d07mr83667295e9.3.1797596744552;
        Fri, 18 Dec 2026 04:25:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 15/51] ceph: release the new inode if ceph_get_inode() rejects the number
Date: Fri, 18 Dec 2026 13:24:49 +0100
Message-ID: <20261218122526.3429257-16-max.kellermann@ionos.com>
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

ceph_get_inode() consumes the reference to the preallocated new inode,
but returns -EREMOTEIO for a reserved inode number before it does.
handle_reply() and ceph_atomic_open() then drop the pointer, so an MDS
that replies with or delegates a reserved inode number leaks one inode
per create.

Release the new inode on that path, too.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index f995d17f1c08..cca3d8bfd865 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -285,8 +285,10 @@ struct inode *ceph_get_inode(struct super_block *sb, struct ceph_vino vino,
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct inode *inode;
 
-	if (ceph_vino_is_reserved(vino))
+	if (ceph_vino_is_reserved(vino)) {
+		iput(newino);
 		return ERR_PTR(-EREMOTEIO);
+	}
 
 	if (newino) {
 		inode = inode_insert5(newino, (unsigned long)vino.ino,
-- 
2.53.0

