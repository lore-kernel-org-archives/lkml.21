Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728465;
	b=FMdyzoeZszZq1hcyx3jWa6wnlkrWTdREsGuqISgjX1hQ/mAchwMKyrM4vYC0Qyx1fot4
	 4sXKPaWAjD49HWEvgzsy5t/1Wkq/1NN3DvoEO/xZ+MRLTzHO8nXU8gJGKLIHlk8V1jB8o
	 YV/pz7caqDXifnr+VSTZlY8BH3zoIII2t1ZDkFSkhGGeynhkDu83IvxdgXkzlxas29bc9
	 kgYy8gYyV8YNS2rfuqw6nMRyK0lxW6CXLjcwrrzVPjlmKhfDzZbLtJP72Ntq2FdGR7VCV
	 XcntrCcS7XU1vuVHzK53ga6c6FyVOEReoWfy8DK9P5HGs1yQHWseAXboH6wuCY3vWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d25npgrNayDYhM6DuSoxlygvtf2ISbB1DWKMiwJR84A=;
	b=Xv7cUQ9FGG5yyaHHTRLppWkn6HcZfxi8vf6kWpfQgE9JH5VrHKWUaVYd8ZrBWdOfMiAp
	 JCwJmDckqM16M41fN6VZKZBiWNOT/oi/pZeGi5yx5VKY7hEAXk/TvrDIrEtHUarLOFHj/
	 d8LobpuD5yIXKVYfBL098gEl8NYUlnnqqKLsctzQQG7XIJRQr+CORSFN8P31C+GcVOEIu
	 vyuYTSLjpqMwrJw18oQsmEWzhch0rbGd9MwuSvCsHTobqKlAb8CKZbyAVLLjm+QpiWsIF
	 Vg9O5JRqQN6++Nqe4EhzSyKGfKwhVjeHqHS9XdRbsFYUQ1G5Zlw8cRiIsp9ZgjWNEew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgWpvNNw;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998FC606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgWpvNNw
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce14f644f55so894930a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728464; x=1797333264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d25npgrNayDYhM6DuSoxlygvtf2ISbB1DWKMiwJR84A=;
        b=BgWpvNNwz7htuBF0Q3cpjYKBPPMI9J4RdFUJ5tACxSv11v7ixJhkw0OVvo0p4IY8tv
         SZNxFkE6wXy95he+PagS7RuTPp9WxGwsbNN65xce0CMjXYv0pc4wcEoTUmBgMoyII7u3
         1zOyXhb2WRTWuuR/2F436uKdpoDxJKqxJWDGMpA3xw26TpfsTZdDceEbz8dw7b0WFHZ1
         m+Xt2pWReX/H5Eb2Vx7KAGu6aEnrVb2W9FW9z66fHlAlgm0O1GF2YD7G3zD+TqmZXJck
         gwXFoPze4r8E3rc5Vg+uYE6QUzOAt8vtdu06SFaJUHwGiXr/DR4MWIX+Kup37PM7oZ9W
         vgag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728464; x=1797333264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d25npgrNayDYhM6DuSoxlygvtf2ISbB1DWKMiwJR84A=;
        b=egtMyIJaT1WShk3l7vqXzL1djXfoMhi7RQU9v+0SzxAgBGugbUjNBcgrampCMZ+tLT
         9tJBUFpDbtS3Tyb7N3w+a/m74OZYC/uOcSHF1UPZNKOVoMqnWjE09v/w1eB3gFr7/UQ5
         LWDfHbSOUNeXGxIolBtfKhcHLYKrdb+tFrz1/9GZtL7r/AcVvQaTS8AJlXP4HRoOh+QA
         CTlAKMQCA20/+B43lzhVItOEKMI9zITMwO7lily5U4vwUDProdn3rD658JuxGe+oXdpG
         3AWuv0c8K9w02EpaNpw/ripZjB/V3M7F2RetqqOzfdgj8J5L7pJVhviYI/zsqMl5P6+I
         kdsw==
X-Forwarded-Encrypted: i=1; AL+hErF8XjnL8alEAIBoEOOeaHTN7DfHfBkq6juV5LWMa9Wcz7bs9zWp1ozuKezFrkUXA+u96UwRI/2CTjSJjHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWtXt2Aan4u/YFB5FQikxKRelK14Pj9svYeDMlcVO2nYpLC2vg
	kFgdzmxrjaN9tgA4uauCsUqqM2qzr8xdHzoQmWWFcebzFqQX/zTxhM30
X-Gm-Gg: AZFdTZdaDeHMcgq2t8duvcbWn+lXNmzZC52ogtxWZlPz6hprZj2Mbhs7vsFrkU/dQ2x
	BtExuv25KQdK91VKkWO8elDgTG7nW1+ZPuknP5N3K8ECcCkAR8HYoFKjPXqAONCq+95zUi5zdE1
	0GZ3fcljd09jTSLoo5dssWa0nJnG1ZLfH47fu9NdvTBo6WlZHv92gUPHAc/S/bjWoz32N7jo+eU
	NIHqIMXkNvbbmAw84oH4mX6dpVBpBMpSa9sb/dBkm9KVpWN/AuDtt/AtLRaOTrB/A+2jLDccPgZ
	TYAfJhOJB8rlt1sx3ut4cjg16+NqtlyCAUGGVXQOG1RNu5rM8vUbmWnvRbsbNegwnaeB31zYNba
	3n9UWuvzwGGRSnZVWPwpErt6ryJ1OzE4cE9TNzgpNBUfVXlw6cARMKpcA75icH2jRBT+zVxl8CD
	HsOOlEs3MB6kFyr4Vr4V6Yp+MxhCKox9lAcEr07gKNaxyD/ILUQTDkudunF4meyANgoHxClhFxI
	vhOdNmBykQ97N9wacErRJOH+ehwg9ACFUyVACg2ii8ICFCIQoQsUoaNsJPU2q1SZbcNClfjArCZ
	y6mNDS3rb3Op5EUsngyRa/enaydEPdUux54MvJxi2zqYYf1UPcdup+/O4da0KMbA/9Du8PqltAn
	4yDeNHebytqDiPKhK1LtsuK9etIKuY68ZlMAyjdNAksjd
X-Received: by 2002:a17:902:e542:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f1ba12c5aemr139242205ad.21.1796728463932;
        Tue, 08 Dec 2026 03:14:23 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:23 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 00/10] ASoC: amd: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:13:59 +0700
Message-ID: <20261208111409.59054-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_pm_runtime_enable() in AMD DMA drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Link v2:
https://lore.kernel.org/all/20261204111644.63432-1-phucduc.bui@gmail.com/
Changes since v2:
 - Move devm_request_irq() back after component registration.
 - Add a patch to remove redundant error messages.

Link v1: 
https://lore.kernel.org/all/CAABR9nEtxzKfPEfD_ayUf5m8yMY67SEyH4fytz06UE4W1AZD2w@mail.gmail.com/

Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in Raven and Vangogh probe functions.
 - Preserve original error codes instead of converting them to -ENODEV.
 - Remove redundant error messages.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (10):
  ASoC: amd: ps: Use devm_pm_runtime_enable()
  ASoC: amd: ps: Simplify component registration
  ASoC: amd: raven: Use devm_pm_runtime_enable()
  ASoC: amd: raven: Preserve probe error codes
  ASoC: amd: renoir: Use devm_pm_runtime_enable()
  ASoC: amd: renoir: Preserve probe error codes
  ASoC: amd: vangogh: Use devm_pm_runtime_enable()
  ASoC: amd: vangogh: Remove redundant error messages
  ASoC: amd: yc: Use devm_pm_runtime_enable()
  ASoC: amd: yc: Simplify component registration

 sound/soc/amd/ps/ps-pdm-dma.c         | 20 +++++----------
 sound/soc/amd/ps/ps-sdw-dma.c         | 21 ++++++----------
 sound/soc/amd/raven/acp3x-pcm-dma.c   | 35 ++++++++++++---------------
 sound/soc/amd/renoir/acp3x-pdm-dma.c  | 31 +++++++++---------------
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 32 ++++++++++++------------
 sound/soc/amd/yc/acp6x-pdm-dma.c      | 20 +++++----------
 6 files changed, 61 insertions(+), 98 deletions(-)

-- 
2.43.0

