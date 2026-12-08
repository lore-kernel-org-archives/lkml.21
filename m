Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755127;
	b=XwuyVeK5AUcKGytMirLVZ4ZYfpzpV+6nuJpF47dzhE5Uwqjd4PdmCgeNlhG1HZjcjtPk
	 xJ8IWYBe4n8xx02ldP9U8RD4tFsb8Md0klBx0DRCyIZ8vfqLqu/YHFatZT+ycgQyMcgIY
	 kTmNl0HRnEB8DwVj1jZsoZacUjW+8fXuf5bKRtgPi+4Lg0v5gwCMTOFZdmOEAjgwS3awo
	 1a3KDvEn2AwHL784jl0oW6vF+Gm0gkmce6Gf1WEnaytYI/MaZmD/0ocpLUdi0SJqMuuGq
	 S1T+3EpEJIMVWuKHSgNZcduCg8allBJCQfdYIisj+ZZu3N1UMeA5SXdmnGBcFG2N7aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rWiXt4P4h3ldIixR2EXntobnkCWxeMj0Ftd2ont09N0=;
	b=2DHrW1y39siLXj25vNSGf3wtL9FiaatQEINh7Fp8LwLXY1AIuQDi4pnwcRlmQVWLTTfL
	 PNRSQzY4EzjQpKhOWifyY5SeaW/fs6iGX1s2lyXha2f7Xrh440lU6lkC4DgErKawis3UI
	 cieZKg/zlmAiOh3bWGYeQIWWdFiWNTTClKQFeoQj4dNCjcQIhEh9aWcd6D75L1BDrvBPM
	 5m68gIV0F1YpyPg5boMXZ3lo5vCDx9ixTxvA8H07BKi/1UIKrrPRHrL+Rzq8igU3pAodY
	 4nS94gnssovOZRWXuS8MY0flc/O4mA46KtGsg5RLK61r+0hjIITZQXB7uJBk4wxP/7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDsGVh7f;
	arc=none smtp.remote-ip=74.125.228.136
Received: from mail-ej2-f8.google.com (mail-ej2-f8.google.com [74.125.228.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CAC606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CAC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDsGVh7f
Received: by mail-ej2-f8.google.com with SMTP id a640c23a62f3a-c5248dd785eso2142966b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755125; x=1797359925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWiXt4P4h3ldIixR2EXntobnkCWxeMj0Ftd2ont09N0=;
        b=hDsGVh7fLl8eLITQUFuGHswmPgd6BnL43WJ/xAODIMJzm/blowa5MyntG/99MTnc9M
         D9kaiRhDnncWHoF+em6x2tGQbiaixPX8BZblYbYhSJ6TULZgwk4ON1zt6+ZliohmnsKC
         PULs2fwzStJBP6L1LTFkGnZ++9cLKor+jQGjFESm326gHmqqFfb7I2LKCIpfLNa1Hfmf
         9iOlsou/e1k4/q1xB7Q+K/099Eo9PXFIbVfnWBDc/uhnKbNGsw37DElqUCjntunT7NsK
         EKZ2n7gDDD4jgyjTCwC1WyxK+OauRCSH16Tz5FFusI7JIo2Sg23Yp5KEaK5CY0feq4xN
         eYOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755125; x=1797359925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rWiXt4P4h3ldIixR2EXntobnkCWxeMj0Ftd2ont09N0=;
        b=ZaJq70wqBA6FNH2clV1Hb3WFuWNQPL6zi4Kjag3l0TcIuPAq4pUeLr+SyMyvw6jf2t
         L9qHmzoslDRNNt3mNbs1ARBx/8IIyH8R1Qxi46y2uv/4pOMUqPgvhlW2yvroa2W42ruG
         s9L0wrDVhmiMA+Sz/FZAHAVAyZ7BhKjGWQfG0RQwLzeVwqsF46Shos5p4SZhEIv3/CsT
         J63R8ZQw4VtwL4Hkc59WiDNv7+v6ZW7blnpLWAQ1pKxn2uNPcTuBQP4XikV9MgM3NtLK
         7H9HZHhIuJiwUVP6V2P8e26MkRWZDC4OauD2MSDsirqyOD55e2r0Unvz1W+CsSJYYYZw
         okDg==
X-Forwarded-Encrypted: i=1; AL+hErGE5CjvoPtdBvqUUvNBFg01mVpRTkDNk/O3PPVwwAl1wcPDrRbJ133KrTnF1KWX0B82qFQZDdZGhQ+k8Zs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9T4WbXUQ5m4YS8cwgoDd9nwGjECzsm8hJW1IWtp9H8LmNWt678
	GClxJYnAbXUuxB3Ia5hz4+Dvg2UkOO2yRCFqvrdzYKLiVxhi+zjZ+g/+
X-Gm-Gg: AZFdTZcm/LwbfWBIstAOFDA8dKfa4w4iev/q60h5L00iCllNRZt9zSxgxEmAjKf6NEZ
	pxGzAkSZhlJkwqYZ+WuyBywCw47rj+SGfkpDF2wvHOSX1ALPsf/UW81AKeHDyOcXHsbLhQ0S1or
	/fyW1koJ6QEaApH68sCWKpF+pwwNZP4Yq9I1tBI+KIKA5bfuLdQQzmh+cJc8HrweurhxIoS8p6v
	Ce2B12OGV/NPwwWo/BcVKzmBMF8TKM7rizIKoZ8wOTgEnFAlqZcDwl3KWaT0zL5xihfmu9UK2Kc
	7q00qO1UAbnr54/v41SCSEAVR3o5245eFQTxvd8M8J7tP8ko4hd8/AcT8h7bdNQSjaenmN4Lqjx
	4wHgjwS7QZA9iBhj7sUfQ4/7/WUcwEligiojpYMoiacY0fakbxP7EGrbMwysW82+3KLfLnKnuGR
	hFxCJnRd6F7V+d+EPRvvkflXUl5B1i9xIPB8NL2XphMPKVYlKi60Vp8i7d+L5TmeIrK0Ohajpnn
	K/raYeuypGi5DmIAOCeKNFKaeUbPtAS0iJuceG1BSIUwpGZ4/mROqb1a2OV3keUOtTEaELAD9zt
	x8cCPQS1KFpNjy9TOekBzNlCRFwubDQ4zMfFxG648Jaxsm5fBrlgw7aosfrFJ/frzPi2l5awXyS
	XAuAw0HfcMhz/Z11DiKjYEYJ0sg==
X-Received: by 2002:a17:906:b791:b0:c55:7e1e:c956 with SMTP id a640c23a62f3a-c559648d196mr21700266b.23.1796755125195;
        Tue, 08 Dec 2026 10:38:45 -0800 (PST)
Received: from zhongyuan-p1.home (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net. [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51eb9sm1182866b.62.2026.12.08.10.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:38:44 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: xz.ca.cn@gmail.com
Cc: robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] drm/msm/dpu: various dpu resource allocation/release mismatch fix
Date: Tue,  8 Dec 2026 19:36:45 +0100
Message-ID: <20261208183645.15030-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261026-msm-dpu-res-clean-v2-0-3d864435186e@gmail.com>
References: <20261026-msm-dpu-res-clean-v2-0-3d864435186e@gmail.com>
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

On Mon, Oct 26, 2026 at 05:25:41PM -0300, Xi Zhang wrote:
> This series fixes various resource de-allocation issues in DPU
> resource cleanup code. Aim is more reliable mode set, in particular
> when multiple displays/encoders are connected, to avoid blue screen
> or snowy dsc displays.

Hi Xi,

I hit the blue screen case on SM8550 too (Xiaomi 13 Ultra, out-of-tree
board support: command mode DSI panel with DSC on CTL_0/LM_0/LM_1, DP
over USB-C on CTL_1/LM_2/LM_3), and tested patches 1-4 and 6 on
next-20261207. I left out 5/6 because my tree already carries Beat
Liechti's "drm/msm: fix CTL/LM swap on color management changes" v2,
which touches the same check.

Reproducer: one compositor commit (KWin) that switches the panel off
and changes the DP mode, so DP moves onto CTL_0/LM_0/LM_1, then a
second one that switches the panel back on while changing the DP mode
again.

- Without the series: the monitor turns blue and every frame ends in a
  vblank timeout (29 to 47 after the first commit, 79 to 95 after the
  second, in two runs). Patches 1-8 of Dmitry's "drm/msm: fix SMMU
  fault dumps" v5 alone do not change that.
- With the series: no vblank timeouts and no DPU errors, both outputs
  show a picture. 10 DPMS off/on cycles of the panel afterwards: no
  errors, and the panel image is clean (no DSC corruption).

Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi 13 Ultra), DSI cmd + DSC, DP

Thanks,
Zhongyuan
