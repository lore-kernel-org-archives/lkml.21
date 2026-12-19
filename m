Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702811;
	b=z5+mdFyUUGeQ5dEGRKIJl69UG4BOflLNpvyWOwoR2u8Wc1q34BgmURBHVFknhncy829W
	 tBPdDl2lUVE8A382cvbIPyY+sZbLSpp3m46OidAIuANbgM3cq2fHTorsdnGrtit+nh7K/
	 3psgvaYNIwhWs1GzWEzIiUJ/iUjO9wJvkrSFks1QobvWAwgy0DJH1Vga+2/TdzrnCTer6
	 AfpkIj6EWhGadxwLRFbFrZh8SPuuZS97mMZpuKD+9f5fYrkKZQ1NcpjA+MiJnhXmebVfl
	 VeSEG9pqF3XNGeBGwDlRWThtjeNPLIBOx+houKIGLsX6jNFs76dEweQAXaiA1v/6g6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Fv0RI2vw2qpTGnuy+RLDO39AsV063RXcyyItMLH7JYU=;
	b=UI9ruvbVoMzdWwH7x2dt9eC59drH0wW2qAom07k6WyS7aqwRWe5yW60NflM2qDB4LMX7
	 z6+jkk7b5AbdIOuddhcUvvshNnqNqs8iotCJ+HO6h+NmbpK625FqyB9TO79SXHikhZpCf
	 iU8/v5yYFGvUntBb+TI2G4e6hJSkgW+rgPmZ8Oit/0AgkiadnDS7peqiAtWCtrJFUpTkT
	 l4BrWumvrKp/XMr6trmDTWgW3rWlpuWbtcvEW+tiQrZj5mkkPHUi8Drtex3zun7+CEBuO
	 WK9hRbVt+AhiTQboaLX1dO6cGlU6dBgFEEmZIwABskgCkkYpJplcgu2OUAciCj7qwvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMuUNQom;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41045606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41045606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMuUNQom
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9b386a93aso315741a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702811; x=1798307611; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fv0RI2vw2qpTGnuy+RLDO39AsV063RXcyyItMLH7JYU=;
        b=yMuUNQomY5YgVgyWa6Ho106Xc/FwJQiCb+qhokMOTRfhNMYpVVMlcHkkdJmlQ59q/D
         YfI58lB35jEl2gUcMttuRD9xqpCq8slXbXPT5WGXbNfezzTemKTUf+F9SMIhlkPbwu00
         iiPOI319vP/USFFaeHesA2IBBHs/V/fdoSLm9JK4XSb8iBhSHFb6CrUkxF3EeJmc2pyO
         bmTFMnTXxQv/364aG9nA52Cu9CteqYTZDzBIfYNtk44GhAg4xKE51KquaFyLRehUwKtw
         sIxQhm3jhaGVWLgadtrZLNU2EBUdHcQlrQ2+4ht14auUYgs8SGkShUThJ6gkj5OM003A
         bphw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702811; x=1798307611;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fv0RI2vw2qpTGnuy+RLDO39AsV063RXcyyItMLH7JYU=;
        b=hfFB3aPZwyOFQMpB0BHtRJzfPcAizSdNEFW8/UgYKpFi2kcSgJY3JKFrWPFfWAFmdK
         gdqQxtTofipKYrWoAjY1HfB57Mi/yXe8V45BDak2shEsHedBS189+EeyZAZ33odyn+px
         S7gIMnpFSr+Eo0zcUq5J4RJxmkV3yChM0sy4YjZH2yEswJukJlPk4eom9L5bySXcMI8P
         tyqXvUx24S77XV9O31VB8/wtF2bpAAX0pYT6cqwlC+GuXVpF3xal9Ez1xhS96jcmg3p3
         +p1o4/a6AvJMz5/sIb5sonjcJ7HhLTnVjj+iylFcsyaHQKiJHheN79d4VKorHUZ8l8dv
         fxWQ==
X-Forwarded-Encrypted: i=1; AL+hErG2hsZGWUfJumsOPAgQyw79s/puI2QOYZsEfA2GPWp542qavL6nb5kBOM9peqANcH+d6kzS7BSCV3lVSb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuoSU1ywMy7/ggdJLo1zmwTMNK8maKNMygtycMr8JSRjL2OO+w
	dA0AT7CbjzstZOWB3IICs68xbcEk8O9gqf7QbOPuxdpcPGqOtw0HH3Wj
X-Gm-Gg: AZFdTZc4iceZcFm4InQfBM6Nb1Xw3XbVLlnCPabVf0PTk8zT3X17SRTsY/ZgcLceim9
	pfdAE+T0yPnOOUnw76SaOgHj59/8H8vMFZmJnAEGEKol3SPZPHmJ1HREqN0YMS3ZF7lALWaJj4U
	GivUHTNT2Sy58vj6Ju71Q+GIyeCPBIF4mO/dLvnz9fAGBMNpkQdBc+IjEqjGSDBNTeJ+pI8tgRz
	tq5z8y8O8Ino0Mex/M9tYKCp2DaeS45KYgUD7WZT3enxcr9IEuP/1z16lM9f7Atew8jZl08Pekj
	eivjQIl2eeStl5IorbPZEj0iRPbvMSc7Hl5DBYeh37z3yNJMDUvdGGrrD2Gj9EJHbTHHQiHRfNE
	rYKGz37ZGd6CYzFWGOYuFJsMsJ/5kdadLMkvFAmMaMs6AXCCE1z7PE+lqk9YaHMkFrRmXG7s/w/
	uacUW/7znPVFkRMGfsXqVQewPpZ6QsbWwPUUfWEhUck8VYSn6H5O4YmrLF5OXfxttOsz19iSZnZ
	acr8th5SGRmTbnihjY7IeBC6XMygbAGeimcr6/tXXZkyJVve0/qElIZN2gwAG53yukQ3fTixoXZ
	YKb42kyaXG+Ox5Ac/w9s7OScnEMmOmOON2n8yySx68Mqgq4+rju8e9ZGTtqsXfEkjrNQsdPC0Bw
	=
X-Received: by 2002:a17:90b:3c87:b0:3b9:9252:b42f with SMTP id 98e67ed59e1d1-3b9b34b7c29mr1953001a91.1.1797702810509;
        Sat, 19 Dec 2026 09:53:30 -0800 (PST)
Received: from [127.0.1.1] ([155.69.199.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a9a72c6dsm4378041a91.11.2026.12.19.09.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:53:30 -0800 (PST)
From: Kaixuan Li <kaixuanli0131@gmail.com>
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] media: am437x-vpfe: treat input index as unsigned
Date: Sun, 20 Dec 2026 01:53:26 +0800
Message-ID: <179770280630.4150581.930344196122258826@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

VIDIOC_ENUMINPUT passes the u32 index from userspace to
vpfe_get_subdev_input_index(), which takes it as an int. An index of
0x80000000 or above becomes negative, passes the
"app_input_index < (j + 1)" check, and is returned as the input index.
vpfe_enum_input() then copies sdinfo->inputs[index] to userspace,
reading 80 bytes from before the inputs array.

On the 32-bit SoCs this driver runs on, index * sizeof(struct
v4l2_input) wraps, so the read can land far from the array and can
oops if that address is not mapped. VIDIOC_S_INPUT calls the same
function. There, the negative index is not used to index memory, but
it is stored in current_input, after which VIDIOC_G_INPUT fails.

Take the index as unsigned int so these values are rejected with
-EINVAL.

Found by a static analysis tool; the patch was written with an AI
coding assistant. No AM437x hardware was available: the out-of-bounds
read was reproduced, and the fix checked, by running the driver's
index lookup in a userspace AddressSanitizer harness.

Fixes: 417d2e507edc ("[media] media: platform: add VPFE capture driver support for AM437X")
Cc: stable@vger.kernel.org
Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>

---
Found by Facet, a static analysis tool we are developing. Claude wrote
the patch, and I reviewed and tested it. I do not have AM437x hardware,
so the driver itself was not run. Instead, I ran a userspace harness
with vpfe_get_subdev_input_index() copied unchanged from v7.3.9 and the
body of vpfe_enum_input() copied without its debug message, under
AddressSanitizer on x86_64:

	index        stock                            patched
	0            ok                               ok
	1            -EINVAL                          -EINVAL
	0xffffffff   heap-buffer-overflow, 80-byte    -EINVAL
	             read before the array
	0x80000000   SEGV, wild read                  -EINVAL

The driver builds without warnings with W=1 (clang 21, x86_64) before
and after the patch. am437x-vpfe.c in v7.3.9 differs from current
mainline only in unrelated lines.

I can send the harness if it is useful.
---
 drivers/media/platform/ti/am437x/am437x-vpfe.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/ti/am437x/am437x-vpfe.c b/drivers/media/platform/ti/am437x/am437x-vpfe.c
index 83450f1..a225a98 100644
--- a/drivers/media/platform/ti/am437x/am437x-vpfe.c
+++ b/drivers/media/platform/ti/am437x/am437x-vpfe.c
@@ -1544,7 +1544,7 @@ static int
 vpfe_get_subdev_input_index(struct vpfe_device *vpfe,
 			    int *subdev_index,
 			    int *subdev_input_index,
-			    int app_input_index)
+			    unsigned int app_input_index)
 {
 	int i, j = 0;
 
