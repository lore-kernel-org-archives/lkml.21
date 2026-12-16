Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434361;
	b=vlUWcq3BsKpwX0WvoNdrcE4LheXSCAP7Rvl8lqVJPDEpFYVhRDGi5Z8oSowtogL2lgn+
	 qBruWhoEA7lkUabHrxkLOSyrP1tf5XGd9QJQss0ZzPhgeP2IPjq/0hi/H1EicjKKcKwBA
	 Jtk0C2fXwqT83ue8yNfdEczCNJPU8j3cOUPaOO68MVNs1PYJ5mGK78MgRtvRquQkNDtQV
	 4iwp/QD1q+vgZXbGvB0mdsIeGWqEQTa8qC/+ZLAGFMlWA5wIKVxp4hMsHVZsVPTrTnf9B
	 z5ML2dgwUi9cHEyywYcypytJpxbkrpeejsJmWOCJKnyEuRIITfCrY513TWVjGQM8Tlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wObg5PB4SjZn70H5Ar/jTgurf+Ppf2t2zpSnzljE9Vw=;
	b=d8PRCp/iJVj/FxJklR6g8R+FNKqNf7FWtaNbyJUMf7TbvPEdWCA2HjsmE0f6Q3BOB6eJ
	 Co5+ZvqSINWvPzPbum0Llqrx0luB//uWQgmSVp/HqE/jUmWSMMF8CAZB6+cYhNv2wgh7N
	 gNsJBICdY3W8vwWYGE3gcdpAC5pRPr3HuxgCBEkZXox//4bsfQWgkmUPoBWlU7yWYNdUl
	 9VrIZXT2GepLvIBJWBhwdB98jdnFxQM7Lol6S/pFEQQCb9hwzgFCZIOZTWfh6DL4yPFc9
	 XSroQfNJti1NjXZRYXhf89Mx9N/nNpiMdnC7P+Uyp4mm0RL1+Jl/nfc0usmShLJ6kDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KqVJxOV2;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0A7606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KqVJxOV2
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-930c0f9c1b1so225907585a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434360; x=1798039160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wObg5PB4SjZn70H5Ar/jTgurf+Ppf2t2zpSnzljE9Vw=;
        b=KqVJxOV2VFGbpYer0KWvnXMCYpmWVFN9jJYDbRmJYie3BNsmZZoOI4J4bpcEtfehAK
         zVwn6OET3iXoeXPk1hUS8X3YFRsDP372ulDmk/SpuJOZAQtpjcSa7LD0oDkjK+PzwPnO
         El5gV8VYTR4W4MO7OwtQ1ggSF67NevSfxW6Ic+GGF8Crt8JKH8P1bwUQt/xBUkBNoPzo
         yt2UhVmgVRfMkVL9+CBdedUDZTekh1BW3RTl4Uj3aOb/Q5fe4HwUyus6Q4XETHPE3d/r
         Uqk2j8lm5oyU17mAdFbTFSk2w8FnOp3cYRWTxtoCpNKz5wMbl0YcvIAKeJLKomqSMb6Q
         +BLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434360; x=1798039160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wObg5PB4SjZn70H5Ar/jTgurf+Ppf2t2zpSnzljE9Vw=;
        b=Hi3rmKQw5J4wpMp+gmh2L042YOw3AYdaqpgKhc4y8CgjG7B8OUF5S7he7OXS5PELEQ
         mxki9fO2NlrJYSCVSzQhu6BOLcyhKUd58uAm6PFFd4c+OtjuHQy+5yFTFF7A42XYn+lC
         8SL4ZHDyhTvBhdgscvrCmUI+Opi4bSEVa3oQgrA+QfiPWdCvfCScyvaqephhk9/qF9js
         aY+6cYhIE9fiDKdnr4B4P9iTUz7tNyOeHOWKymw7klJz60EeHtpKcHaU8PlttTCNTupu
         QeJuDRd5+XB4T4ZuotL0gcoxTdSJCqZ6IBf+voXwhs9O8sC1itlI0zS7HUHDZVvLcFsY
         Lihw==
X-Forwarded-Encrypted: i=1; AL+hErEaa5uAncjdRNlpfZGAVxgoRot1491avYPg388xToFMV/YNB3tODR1FTB30SR+PZX8aLbZTjVmPh6yrRDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqsaLRihrzZBdOTjRjLtbqtXQQIGtMObRXmL82RUzi3VsoPtHW
	0OP3miZ4Os4aPOcFZlwnE7pr6Kt0wjTYTLYcTQZwxNap5AEnYtIYDoQ7/GVYRIq37U4=
X-Gm-Gg: AZFdTZdv4FCIuRYDesimXzOxLGANSZrNtjIR5Nj+2leGpWzUAd3o6Vg+pvpk8oCeF0D
	co5lygUSCFiFSkGqOXv/FtvpGqMUGmaZVpG9uG9S1DyNxQ1RAJc/GnwCZtHVtlUUYecCopjvo8+
	QmGf6E+zcFwynbNFseVUnhtmW3wdFcIEFms8xrAJ7xjZtqWE/KdTuAUUG2JMesapgFzI0bxdJxz
	rM18EMJ1YpIMGfX/9+9jj4MMdxXIeyrx0eOmsZHOgQ+FD8K3gHFn+F9zH779lq5jZtSv5VXB/Dg
	htTmwa9s6Kgg1camOnYiO/Zny9e8UdNf6z/KryXvqvY1ZskgWnLZ2RKv7o4EJtWyBQ5EHfZcnwc
	FBn/XQcAkZO9QidiQOaYs/A9JAE5MysGJF01O8LXbGkjTLI7/9urFv4ZS52Xikh/vSmysOKUWPK
	N+gVArXU1Eztf+DThiIXmUFtdbJMlvmsviV1txN+iGYGGtMysmtSVE6kTChP1WbbmGX8bE7z+S9
	oRc1OMn+91I0CxaFfH9vx6UUfHUpQ5ZKxUkU7KzLojajImf+FcfaikWOsmdomtjtPbTy/DkEKJ/
	HIo0IHndkTsyOlBmX/FTm+nYZrG3mQ8T0xjz9d0HB0KYfJbeAlPqUhbjD+lBUVQiUo+qvCujjO4
	Vo/Qn3GHftr9UQzmLyzjbaQS72TZMKfbcNI864isKKf4=
X-Received: by 2002:a05:620a:2401:20b0:949:94ff:9967 with SMTP id af79cd13be357-94d49fe3610mr364251885a.82.1797434359513;
        Wed, 16 Dec 2026 07:19:19 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554674sm197865485a.16.2026.12.16.07.19.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:19 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: pci-epf: bound the SGL segment walk
Date: Wed, 16 Dec 2026 10:19:18 -0500
Message-ID: <20261216151918.84169-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

A PCI host can send an SGL segment containing only a descriptor that
points back to the segment itself. The parser keeps fetching the same
segment with no limit. Limit the number of segments the parser can
process to 256 per command. Commands with longer chains now fail with
status 0x400e.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nvme-7.5 c39d0347ad6e in arm64 QEMU with KASAN, using a test
module that builds the pci-epf.c SGL parser; no PCI endpoint hardware.

A reproducer is available on request.

 drivers/nvme/target/pci-epf.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc660937a92..f29fbe8d29c1 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -32,6 +32,7 @@ static DEFINE_MUTEX(nvmet_pci_epf_ports_mutex);
  * use 4 times the default (which is completely arbitrary).
  */
 #define NVMET_PCI_EPF_MAX_SEGS		128
+#define NVMET_PCI_EPF_MAX_SGL_SEGMENTS	256
 #define NVMET_PCI_EPF_MDTS_KB		\
 	(NVMET_PCI_EPF_MAX_SEGS << (PAGE_SHIFT - 10))
 #define NVMET_PCI_EPF_MAX_MDTS_KB	(NVMET_PCI_EPF_MDTS_KB * 4)
@@ -1020,6 +1021,7 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
 	struct nvme_sgl_desc seg = cmd->common.dptr.sgl;
 	struct nvme_sgl_desc *sgls = NULL;
 	int n = 0, i, nr_sgls;
+	unsigned int nr_segments = 0;
 	int ret;
 
 	/*
@@ -1033,6 +1035,12 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
 	}
 
 	while (seg.length) {
+		if (++nr_segments > NVMET_PCI_EPF_MAX_SGL_SEGMENTS) {
+			iod->status = NVME_SC_SGL_INVALID_COUNT |
+				NVME_STATUS_DNR;
+			return -EIO;
+		}
+
 		sgls = nvmet_pci_epf_get_sgl_segment(ctrl, &seg, &nr_sgls);
 		if (!sgls) {
 			iod->status = NVME_SC_INTERNAL | NVME_STATUS_DNR;
-- 
2.53.0

