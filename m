Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181389;
	b=Ys4nZoLNBhxRStxgoW+FoiSDXQ+0TdFwk5LXpzILUveX1E/Je1NJPllpv7S5QIUDbBnT
	 o1Hehib7BwmRJd2McibIXobF8YfjEZTRsve3OdbuJuSlewzMN9S9o9R41k+fzcYyv26c+
	 IAUjubFgoiJwa6idZbRLmnSKqnxVdgWoZRNix68s/zBCoevzjFOR/WRVnzBw4c+3gUX9s
	 VPNCgR/iCLsUSDibUXrLSOU32LGfGpjOGvu2WApdpUa3s5R5+NMH/vw15dPisHpHJq/Nb
	 SXEm0eFcFZhMOWQcqE5POBatFHcKPEuKjqqGaMGAuarDyldkrA1h1S9j7HoIGkaW+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DsgA25NEyI53e1K8oa2Qw9WCF7XmQAZVYtld+hYZXAU=;
	b=s79ulg7BmByDRj4q4bsJySFx5xEGDjhs1FCx/HWdYH+jn9Ax7uKaY2xlynZAw2v3zkcL
	 xrAkEhAceEhVmGPZ0lkZgk3V+6eDllBWz6Mgz9LVpe0xaPNI50BIgVkQP94K4dx6nHA0j
	 J+BD+xKEG8sTCUSz2Ef51UxzEcmAZyIpSjFQ5dWjcyKWgYWhxcnZUCS14IeoA24Vx0M5L
	 hx+rbYfft0B3ShE7+x7IpuiFJhEbZynmYliLplNgItIkmMfRieDbrp6lcP0uHOz6YqUGV
	 Ed917OyTec0aL7vJXnSmU2OsDlnIn/PekLvsgOmaqsssJ/8a108xPdjG7k4KaRoEmGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0xA9pDU;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9924D606A69D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9924D606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0xA9pDU
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6798920f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181387; x=1796786187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DsgA25NEyI53e1K8oa2Qw9WCF7XmQAZVYtld+hYZXAU=;
        b=U0xA9pDUnaaqMhga3i2T8V65kZ7UqgBsgg8q29jPgEYt3p9XZhXYfk5fQS5o2azJH/
         I7mkIzYOK+1CPXzpn0qcFs6idBgRvk+/a71I9XI+jEDPShMwhbs2aGoUE5OhFBd6BCJ4
         dULcHYP22K1fgqgNE77L/oarzkiloAY8zzH1WwzqffjdH4PLKCWI7k4MFaRBPMzZLsBW
         LHTebKiPttLiYVdM3U2DEScimtKdfk0vJvMCBGB76CjcqFXDd8JpGvPpGfTRLtT55Tiz
         vTCBCMXYV1CmZwXeVjL5EOnsSzV1sBVi54gSEI+IjV+rgNjFjAHp8bUViukSslv6dUrS
         hlzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181387; x=1796786187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DsgA25NEyI53e1K8oa2Qw9WCF7XmQAZVYtld+hYZXAU=;
        b=iJvHPCCJtve4eVPTpKtyhUaXSFW/Ye9kCirgPNIW0wJvHzwlCfma986C/djN4ZJPAL
         X28x8SU44LsvW+r+k/SgfA/yUE2HQiSOYXOGOS8c73ZmrTlZa6e1fh0GGmXcMrt01k8L
         6QOLWXfDm5d10+BvSVZcWrvxZYeExoYC54EmhABG8he8kET0M0k3Z02Z+/CZd3ct18LK
         kfkDYrmtv25rN/a8xX2JEkSyKlvato4WwdnokojQhio5Wc2rL2Dw9QxIXUoimUfw4Dza
         vkOdReR5YGdWlIy/VwiCaXlpNNXCrYFl5OGd4Ip3GZsDNZEUTIRLGdu81dU8M/HxZ6mU
         vRrg==
X-Gm-Message-State: APuU4Z9vigxGh8Jq4yKvBqg+hkDzzrnRXgVeiuls+AfKHkxQB8Ln1i9u
	dAxG+jgXAMSVcvmh/riFlpC652pzjMWKHvN273OtnZ9jhgwPZ2i5Pl9FC9+DBPm/JUQiPCi3
X-Gm-Gg: AZFdTZe2kmVeFElZjFpRf8AF7WlJw17DDNwXm6LNWJ1uHDYq7JRI48fIcoJCAEEaGBe
	7nKW8xZGNr8Qq0S8ebk92z/YxclnV5In2DKt1rh2Td65qpcCkzlexz4PLzAvXPqFSQx5Qc3zcDC
	SDNhLOOzpArgjKJHXOGJujYgI+eAwJah1opt3Cf2DTXAzM6P7PM3GsfYu70bdYsphfXfnUslVhX
	cDfCYN8IJ7Iy97Q6nnCoWYkPwP+T6Irpae0TXmTPC6jzd42AxJGUwJG5vuzlAUY0A5OWkvQWZPE
	iHhlcZN9B97ctxtrM52tm2lkHd0S1G48MH1plhSaU6mc3P+stbFwd/pJ48iPPJpWqYek1dwLWy2
	qstXrJz/f4Ff3/I3yne0/XgDps6rXJHWdukHDoz2tUvBsju1g31y5QDWdeOCMmRNbCyEy3Xc6aJ
	IF6lbkJjYDRagyyq2OlR6cg65eQEMA/Lf/TIM26yF9SM9eewbB6L/rjT7dtVbVIxRCl27kHnwn7
	ba2eZtRVq00aRMk60hIAasVF0NWT/CdOG6kZBXkUZZ/T4/1ExOlrgL7iueSuYe06bPPodnHiwyb
	iheOm4y/PW9JVd4cCUNIvIJUV9zuYLwWXJjVAA==
X-Received: by 2002:a05:6000:2602:b0:48a:f404:695e with SMTP id ffacd0b85a97d-4abb5518f07mr79213892f8f.50.1796181386952;
        Tue, 01 Dec 2026 19:16:26 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:26 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	fuse-devel@lists.linux.dev
Subject: [RFC PATCH v2 18/22] fuse: Check CUSE and ioctl buffer sizes against PAGE_SIZE_MIN
Date: Wed,  2 Dec 2026 03:15:21 +0000
Message-ID: <20261202031533.1665444-19-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

The BUILD_BUG_ON() checks that CUSE_INIT_INFO_MAX in cuse_send_init()
and the ioctl iovec array in fuse_do_ioctl() fit in a page cannot use
PAGE_SIZE, which is not a compile-time constant with arm64 boot-time
page size selection. Compare against PAGE_SIZE_MIN, the smallest page
size that can be in use, so the assumptions hold for every page size.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/fuse/cuse.c  | 2 +-
 fs/fuse/ioctl.c | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/cuse.c b/fs/fuse/cuse.c
index 2538db153991..607b74731f76 100644
--- a/fs/fuse/cuse.c
+++ b/fs/fuse/cuse.c
@@ -438,7 +438,7 @@ static int cuse_send_init(struct cuse_conn *cc)
 	struct cuse_init_args *ia;
 	struct fuse_args_pages *ap;
 
-	BUILD_BUG_ON(CUSE_INIT_INFO_MAX > PAGE_SIZE);
+	BUILD_BUG_ON(CUSE_INIT_INFO_MAX > PAGE_SIZE_MIN);
 
 	rc = -ENOMEM;
 
diff --git a/fs/fuse/ioctl.c b/fs/fuse/ioctl.c
index ce1807704da6..3d57c7c75055 100644
--- a/fs/fuse/ioctl.c
+++ b/fs/fuse/ioctl.c
@@ -246,7 +246,8 @@ long fuse_do_ioctl(struct file *file, unsigned int cmd, unsigned long arg,
 #endif
 
 	/* assume all the iovs returned by client always fits in a page */
-	BUILD_BUG_ON(sizeof(struct fuse_ioctl_iovec) * FUSE_IOCTL_MAX_IOV > PAGE_SIZE);
+	BUILD_BUG_ON(sizeof(struct fuse_ioctl_iovec) * FUSE_IOCTL_MAX_IOV >
+			PAGE_SIZE_MIN);
 
 	err = -ENOMEM;
 	ap.folios = fuse_folios_alloc(fm->fc->max_pages, GFP_KERNEL, &ap.descs);
