Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276368;
	b=Px1At4pIpsl6lSmBPUZexFKUc+BtajJdUMbOuemgrV8lYNquVVZBnYoxExasOP1PcMmN
	 uoNqLMVC4hu/9ZvdDL2ZpfdECkyeyK5pNRSnVPnaEiJWv9LLdUnZbXXztq9Z+HofQL11D
	 jCDG+SOkdWKAAC/7cWGkXBrueagnderk5VmqFgYcoh3+yKLeCdpcArVyCZSD7vjekgS6z
	 eug0iMAB8/XFxmP56ylVAzLzo24NtsTWA0B16zfHg2J7RPl1McxMXw1Hx2qx1nOQlbhWr
	 P/FQFoPB6G4CZOK3vTaNlaq/DCjJbgHbqbhYbIDRyueswneamt+wk3awzudFN2mSntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d6t4I2d6dVWkQmZBoE4SqcKlB8idPcTAsbtshPwbh9Y=;
	b=wFhy2uMBuhvU2qcOhx0a/QlIogS3mf3txfsmcrLUjD4X81fruZ0UHu9ncpQ8CfOkoMWj
	 5qFIBoyAhTlpPOKewCx84pgI+sUCr3T8ZUwEC04TeTAYDvP9Eb5H70OG+iK4i7UEMVdaD
	 Y1kAaKMmVZPeOQlAPFNDbTtFjBlHEwF3zVy99rnfVneOFPJpJsGQlofjPEFOPI59oYOV+
	 Gc89BNeR2NW6rTvMjFhr+vRlryAjcpHE2AATScvmY+3Wk8crXHIsQt3QIhTVbeb7THc+a
	 dQ3PhzAI9ePSx1P7YQ15MusDgvap70rphLcaVgOaHAb+7ljjFiUOS+AT5cH/vEnwUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W0n/J/OC";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDF7606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0n/J/OC
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so1765880a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276367; x=1798881167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d6t4I2d6dVWkQmZBoE4SqcKlB8idPcTAsbtshPwbh9Y=;
        b=W0n/J/OCUmHr8X3R2CQ6u51eyPrzeUVp7ggrv3z2qXrRAIK9LrD/a8jwuzBHDsmuLQ
         PUxDhb4g2ZH+o0xBtynJxvrriCMaqLIoXpAXMSByyizJxFzsydM62v01FXTIyX3ginBa
         ws015UrlCwBV0ADMYTa5PpfLTGQyLixC0LAWV49CUzXF7cPPvSkLCvUwzijNUf/jE1/S
         tdZQCkcMddakmFq/u8WmmVsHABHZMpygrrc17hGdYkDi46D/Cs3kcCv0h85sjEC1ncfH
         IYaVWRqMz2LYUQrtt3eqgmDy3cxdktdaV6cgr/ZFWWpaT+b5Ujh/5sXarZakvC71os/8
         7wcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276367; x=1798881167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6t4I2d6dVWkQmZBoE4SqcKlB8idPcTAsbtshPwbh9Y=;
        b=UzO+n1QJoeunDn93drxLOE/fy8t50qnm+W/qZVPEpwv9oHBHvFpWBpPxvXS7IOC7Uh
         FmxM2lWxhVoNlX8ANNkjF7xvnmqZ5Wo9vcu2hbCKpV8lqzPbLfuIJkfRDAI3b5QtspVH
         LM4eqnct0K1vRMQVsmVvPEFSelS2XV5fHHjSSX935tOfeL0PXjAbOBcHvA6+HzG7Dth9
         horNF4UF6r76QIjAwe3hhv/HGFrU620mqo6bR61/HiMBhBwokNJ8XKMfrcktS59HvI6L
         PPKPmF7HhUI9nkgAiP0K/UiuWBU0N6Vs9eD5QmHUQiG6OsmNhpviny+uT3Gdd8EPDNSq
         oF9A==
X-Forwarded-Encrypted: i=1; AL+hErHOLKyhYel2ErRugk8HD4kOd4AvYkKWPHAfsqpVkkYcRy52XAZYJiDzYl5x6Zpt9dWsX75MRqkpQG/vcRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWoXNN4HQ9LCI+AJacz0TmdkeJX+C41NdjUvbOriXnwxBxb3K9
	b6kuZTU2WS/+B1txFmlwI1ICyUP5XS9l/TVuLBJyeY/WjjhyLXx6cfHS
X-Gm-Gg: AZFdTZdlyIx4onAdhChjr0QUOI+oEDRtyaCFXSKnEOj6yw1gBKutwrXKMda+MusoW5e
	oCyclbS4L6d96Fyy3CSQvn99RF7mEMJ6easIFNe+e5rzy20O71aWpvcU8nA+ElCQ8L5ePKKFafU
	2OR0TyYGB/tYrKwNg3uVGF4A8OF1rJ84PDjYkM2aPwH7Nm8QRUAfs3AwLYr21K6G6+xqjZ1+8zJ
	ajBmk8S5eTEPidDcJThieftH4lNdLexJrrNYeqftGCU6o72Sk9JvsUM06SSFt8Rp1PGXQkHZe3o
	etAWJnJAZmlgLsGncRozCqhXrxC3TwaHj07Ykv/UaS9Z+SkacoaiiWxviKBdCw4oP6N0FL949r3
	ur13pr/KFXj8qkkCYZtqp/hwb6gDzPQPzojeGwr8aSCLc2lgTJeloL81N3oDkMBTVt9XUe0P0mb
	dLd/PxgTRoKp3CL9P3zHYWYQqm4OQz5UIf8nUU/63VBMYVGCpd68cRncIaYuw0N0i3jCrhQi83c
	GsUzSq5vW7mTj7SaLVS1/LBK3+kOMKyW7TpxAK3ennZK6dREbNUAawSZwUVh05nAQfWUBXYdaAV
	QOe4tO+h0Q/Vin/mXEnVfsKZ/0sO2P6epWwOtlAXyDZAig==
X-Received: by 2002:a17:90b:3144:b0:3bb:7591:4a9a with SMTP id 98e67ed59e1d1-3bbbb7bf3a4mr11196145a91.33.1798276366854;
        Sat, 26 Dec 2026 01:12:46 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm15910213b3a.6.2026.12.26.01.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:12:46 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] nvmet: pci-epf: fix buffer overflow in subsysnqn_store()
Date: Sat, 26 Dec 2026 16:12:39 +0700
Message-Id: <20261226091240.245016-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nvmet_pci_epf_subsysnqn_store() passes the user-controlled configfs
write length len to strscpy() as the destination size instead of
sizeof(nvme_epf->subsysnqn) (NVMF_NQN_SIZE, 223 bytes). A write larger
than NVMF_NQN_SIZE overflows nvme_epf->subsysnqn, and a write without a
trailing newline truncates the last character.

Reproduced under QEMU with KASAN by writing 2048 bytes to the configfs
subsysnqn attribute, triggering a slab-out-of-bounds write past the
kmalloc-1k allocation from nvmet_pci_epf_probe().

Strip an optional trailing newline, reject empty, NUL-containing, or
oversized strings, and bound strscpy() to the validated length.
Verified under QEMU with KASAN that the same 2048-byte write now
returns -EINVAL with no splat.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Fix NVMF_NQN_SIZE in commit message (223 bytes, not 256).
- Reject leading/embedded NUL bytes via memchr(page, '\0', n).

 drivers/nvme/target/pci-epf.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc660937a92..32ef690ab78b 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -2531,15 +2531,19 @@ static ssize_t nvmet_pci_epf_subsysnqn_store(struct config_item *item,
 {
 	struct config_group *group = to_config_group(item);
 	struct nvmet_pci_epf *nvme_epf = to_nvme_epf(group);
+	size_t n = len;
 
 	/* Do not allow setting this when the function is already started. */
 	if (nvme_epf->ctrl.tctrl)
 		return -EBUSY;
 
-	if (!len)
+	if (n && page[n - 1] == '\n')
+		n--;
+
+	if (!n || n >= sizeof(nvme_epf->subsysnqn) || memchr(page, '\0', n))
 		return -EINVAL;
 
-	strscpy(nvme_epf->subsysnqn, page, len);
+	strscpy(nvme_epf->subsysnqn, page, n + 1);
 
 	return len;
 }
-- 
2.25.1

