Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719733;
	b=WpdFjmC+gxKfV2ItoqagL56KnZSDVNrCsxEtZs1PN/Q0FAhC2lX/pG2gwGZ+D426erwN
	 X2NMIqOzkXpcXFjfp8J0KlBWaD/W48NT9QLmYp7HR2LXgTYd8NeO/8PzDhQjwZmEuJEML
	 coV7a59qEfRTgVp25dyA/OKOa5a8V94uTPA792yjFqj4e8AaK+HJXGnlA39oUQtczDMNH
	 T79K/WlTDZ0fl0Gqg1PdXkHu/LMzjZ1925SvftkF8L04sd1yH8f2xVYYneD6EUwsgAQBJ
	 5GR3VbC2Fe+ASqmXZ97LL/Jdr6Zv8IpCHUxIGgQA8m8qqeylqnXnt9LkFEXZXjIM6Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jU/twRM4maJpD2GSINWufLxArHqU33V90VBezZVFTZQ=;
	b=amaUgo2oLhyYUO9TtsaFQ1KzMCpuN0YR/lhNceXeXWvWyXTya2MDNiBd0VSUF4wDD0qr
	 qfPsA1h+p6PHcRl89y/JXpyVRnaV3ZGPmuCnI677q7JG+gb47ULJ1xfzDpgZnSkMNS9rY
	 miSJht6AbSLypThaL5dBV7jGFyQB7AZnDD7Bkb2UYXOYEcz/EDLyF7MX0OKW9Ovr01f4p
	 2HxbgxigOlCZ96gz/dcob8neLPsIdpyu91xxbcdNeyDlnTDCjoE29qCKb0AnpgFnOSlft
	 6qfsTrTOzC6CGxTk+t4avl3VBANmyM89NFPzMteOpc/66HO/j1xgWTyZ1TObLJij7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIbXkdrD;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68245606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68245606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIbXkdrD
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so9539634eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719732; x=1799324532; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jU/twRM4maJpD2GSINWufLxArHqU33V90VBezZVFTZQ=;
        b=RIbXkdrDsjGbKFfKb9TQ+v6qacX6TMewsXIviFRJYQlUCQYp1Q6ELq2LeT/MEFRFt8
         h35mSKFLAPILTvx4NIlqNViviXiCaDegwsS/utuifeNS1LqfVqFTT3lrRp6hulnqrbQj
         nC8TumhwMq+qLVtDUBebF2gK+U1f4W63DCIkwYDfDLBvdNGrDbcV4ePh2XqeLBlNasnY
         ZidsV30ORAtOviz7waNPXAz99Nd7XgLci8/6sdoadwoQ6VmAZG3RKAuPNgNmckANpjt6
         RnE08k2Yy0D4OYwSo36voaL+ZXwZ8GhUdvPln067sp3Bno6rW8RSuUG2uNuw85BC6bKQ
         7JYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719732; x=1799324532;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jU/twRM4maJpD2GSINWufLxArHqU33V90VBezZVFTZQ=;
        b=qT9CKPrRrF1squqCAJ4CXLIr5PBA4S8rlhSiD4rK5gocvM9fwm1drPypMVkYlSPQA6
         8Cwxz0adcDP6VqjSLt2ILIdyiZLjliLwFpPxg7AvWeNI+7uqEZIllZeTtyFK0Iwnbr2O
         r9mYG2pmFzlYpu+PSSIJRHGVm3ct69W0VEPZt973weBLp4opKbo93p/pw5/r3c8WDFmy
         kLlOhMAlywwculKwvKveXOjR5Z+ZEK2c+eb4bpBIrK2vp61qheYbe2O59789JxI9vBxu
         6qzyZ8JPBu+1qby2eMDXy5bW4Oqej9+xaVZWtQwWlBmNyTvLdkNUsXk1Bf5EXd+p9Y4w
         3NlQ==
X-Forwarded-Encrypted: i=1; AL+hErH6ITLT4X0TyoSd5bnIda2EPVQzVqvSTRXLWmfuleHz7J/RB4KxBgVv4WqPwwy/rsLkN+7MWAnvXReFdeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoEWr9o/Ncs3JPRi65YZJ4B36XPtryxgCT+O4osmQhoV7cxGQu
	HUuUWcO2t0QpL7o7v4jVrL1a/5wOY4pwMpcmc+oTxED+16hTy/oZ8/jj
X-Gm-Gg: AZFdTZdBYH6iAxulkxH9lEhWwZZ+Znwn578cATDqTiMuLjCN/mX16hD8Iv2V/yc2kLv
	yXxiASoU7nCuqUa5Hi87tPce913cRcc/xh/RXvPyuF0QsLVv6oiWSMV4gc7y+fVK6Fz3NgVAmoy
	5sHHb7Wx2iCiTAEAwtlowhtAOO+RqnmXjpuw4J9B02ZSx+SoSyF7ZhbZluNmQz92iEoQKq+pNgu
	6Ypaw83AE93viWo3r4KCJe9djsej1G9Yz6ALNj8ST9lekjdsxPDFnP5J9P3x7VuaZ7fVaiUF86d
	iptW28gwTkpu/ldp/7pCV3ueL5mmdozLceirTl1WD3hOzGIjyAXgSlBAZfJIVr6kTz0koADl7Sj
	ZgaKZr6EbDQ/S+tE/Yl+RqnYW11jpwPuOQst6ZUJJtYYGepOGnsxld8uO9sqyuFFS7c3Pwu5nCm
	g6CKtauZT59iFQ473zzpy0VRkdEhEwn8ucwnJ7EQMEkjWFYCuyzGn4PLp4XtsVtgj7uHPY+OLB/
	3feOqtmK8TKYpI51QLFRTX3kkaEoc6fotBa1bFzWaSrskQV9no5z+UbzXLSj/eN+AZX82DsPeh6
	L2fA+5K3eGWaNkSFahAeaw9goiCG8wxPi75WBOi3qZa7u3RSCP44c33zozoglS4z9Qz0+HSouYZ
	LbCzLH4QmGnQWp3WUXkExlDHBykBqa9SpyjjZ21tnY6H9Cj8K3+NIolnKbAHwuNYoA99CIGVCl1
	VIb0XQ/yl++6g=
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr41737845eec.29.1798719732202;
        Thu, 31 Dec 2026 04:22:12 -0800 (PST)
Received: from [192.168.8.172] ([115.57.194.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm82213064eec.11.2026.12.31.04.22.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:22:11 -0800 (PST)
Message-ID: <5d4cefaf-bcbc-43be-a073-610bf8383559@gmail.com>
Date: Thu, 31 Dec 2026 20:22:07 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: dsstao <dsstao@gmail.com>
Subject: Re: [PATCH 2/2] media: i2c: ov08x40: Do not expose the broken
 1928x1088 binned mode
To: Pierre Pinon <pierre@pinon1.fr>, Jason Chen <jason.z.chen@intel.com>,
 Jimmy Su <jimmy.su@intel.com>, Sakari Ailus <sakari.ailus@linux.intel.com>,
 linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans de Goede <hansg@kernel.org>, linux-kernel@vger.kernel.org
References: <20260904134604.595685-1-pierre@pinon1.fr>
Content-Language: en-US
In-Reply-To: <20260904134604.595685-1-pierre@pinon1.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

tested this on one more CVS machine.

For 2/2 as posted, rebased onto v7.3.11: same entry removed, comment text
unchanged. The only difference from your tree is the .crop block your 1/2
adds, which v7.3.11 doesn't have. Rebuilt unmodified v7.3.11 is identical
to the stock Fedora 7.3.11 module apart from this entry.

Tested-by: dsstao <dsstao@gmail.com>

Dell XPS 14 DA14260, OV08X40 behind CVS (ACPI INTC10E1, USB 06cb:0701), 2
data lanes, Fedora 45 kernel 7.3.11, in-tree ipu7/ov08x40.

Without the patch, libcamera selects 1928x1088 for every request up to
1080p and the frames are garbage. The kernel logs "error group 3 code
18" roughly 36 times during 3 minutes of streaming in that mode.

With the patch, libcamera configures 3856x2176 for 640x480 and 1280x720
requests, ~30 fps through the software ISP, and the code 18 errors are
gone from dmesg.

This mode is also what crashes my userspace: the libcamera camera node
is hosted by WirePlumber, and libcamera 0.7.2's SwStatsCpu indexes past
its tables on the unwritten 0xffff samples, so on Fedora (built with
assertions) wireplumber aborts within seconds of any sub-1080p capture.
With the patched module the same capture runs as long as I let it. The
libcamera bug is still there in general, but this mode is the only
trigger I can produce.

I can also test the CVS-side size restriction if you post it.

dsstao

On 9/4/26 9:46 PM, Pierre Pinon wrote:
> On IPU7 platforms the 1928x1088 2x2-binned mode does not deliver usable
> frames: the sensor emits only the first and the last line of each frame,
> and the rest of the capture buffer is never written.
>
> Measured on a Dell Pro 14 Premium PA14260 (IPU7 + Intel CVS, 2 MIPI
> lanes at 1500 Mbps) by instrumenting libcamera's software ISP to count,
> for each line of the incoming buffer, how many samples were left at
> 0xffff:
>
>    3856x2176 mode : 2177 of 2177 lines carry data
>    1928x1088 mode :    2 of 1089 lines carry data (the first and the last)
>
> The raw samples confirm it. In the working mode they sit in the expected
> 10-bit range; in the binned mode everything outside those two lines is
> 0xffff:
>
>    3856x2176 : min=59  max=81
>    1928x1088 : min=261 max=65535
>
> The consequence is not cosmetic. libcamera's simple pipeline handler
> selects the smallest sensor mode that can satisfy the requested output,
> so every capture at or below 1928x1088 -- which includes every resolution
> a browser asks for over WebRTC -- is routed to this mode and produces a
> uniformly saturated image. Requests above that size use the 3856x2176
> mode and work correctly.
>
> I could not determine whether the fault lies in the mode's register list
> or in how the IPU7 CSI-2 receiver handles it; the register programming is
> unchanged since before commit ff1f5010a96a ("media: ov08x40: Remove
> common register settings from resolution-specific table"), which I
> verified does not drop or alter any register for this mode. The 4-lane
> binned mode (1928x1208) could not be exercised on this hardware.
>
> Until the cause is understood, stop advertising the mode so that
> userspace falls back to the full resolution mode, which works. With this
> change a 640x480 capture on the affected machine goes from a uniform
> saturated frame to a correctly exposed image.
>
> Signed-off-by: Pierre Pinon <pierre@pinon1.fr>
> ---
>   drivers/media/i2c/ov08x40.c | 28 +++++++---------------------
>   1 file changed, 7 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/media/i2c/ov08x40.c b/drivers/media/i2c/ov08x40.c
> index 3de06e19803c..7b10780f25eb 100644
> --- a/drivers/media/i2c/ov08x40.c
> +++ b/drivers/media/i2c/ov08x40.c
> @@ -1318,27 +1318,13 @@ static const struct ov08x40_mode supported_modes[] = {
>   		.exposure_shift = 1,
>   		.exposure_margin = OV08X40_EXPOSURE_MAX_MARGIN,
>   	},
> -	{
> -		.width = 1928,
> -		.height = 1088,
> -		.vts_def = OV08X40_VTS_BIN_30FPS,
> -		.vts_min = OV08X40_VTS_BIN_30FPS,
> -		.llp = 0x960,
> -		.lanes = 2,
> -		.reg_list = {
> -			.num_of_regs = ARRAY_SIZE(mode_1928x1088_regs_1500mbps),
> -			.regs = mode_1928x1088_regs_1500mbps,
> -		},
> -		.crop = {
> -			.left = 0,
> -			.top = 120,
> -			.width = 3872,
> -			.height = 2192,
> -		},
> -		.link_freq_index = OV08X40_LINK_FREQ_749MHZ_INDEX,
> -		.exposure_shift = 0,
> -		.exposure_margin = OV08X40_EXPOSURE_MAX_MARGIN,
> -	},
> +	/*
> +	 * The 1928x1088 binned mode is not exposed: on IPU7 platforms the
> +	 * sensor delivers only the first and last line of each frame in
> +	 * this mode, the rest of the buffer is never written. Measured on a
> +	 * Dell Pro 14 Premium PA14260: 2 valid lines out of 1088, against
> +	 * 2176/2176 in the 3856x2176 mode.
> +	 */
>   };
>   
>   static const char * const ov08x40_supply_names[] = {
