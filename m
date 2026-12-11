Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969693;
	b=hSJQn9K53j7d8oZSEFwlEUmMDx5vBCJszqtNosaAEoq8C3+kM0yZtuM9dMFK2S/v6vsv
	 tAkJzLG+9Zvuz/Oi8oVRv7ZGK8j2SqrHmbEvR7ocKa+90pwMj9YS5MZNzAK5/IhRYPsvq
	 DXb/y9nVK0vtnAw3j6yYmTvn5M8Pj9Jd0PPFmPmO2kvsjuWOdJwlk7S5/GvRP0s5cqD3G
	 YbnHlmIDuOptfY9ROnKs4PVp8N5v5DigMaXic33CIs4F/a8VwjrA+s61tpvZmlml5xlYI
	 lauWmWTyVYA2Cpj1stWb7FHN6ZdSe93oooeJZxDQtMcL41Ha4n4DgrzvU12g/JxnPOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Ay0OmhA1C5bSiLXhASo1rt70t5QljTfu4vb+ur+g27M=;
	b=KFDOyKOpjyWRobklpC/NxjiCItfS27luXqpU+PknyEVxBQ0i4gG1PUbYSdY5g0B0uwaf
	 n7bd6gqFOksA89EiMegKCB6QxoEgj01mtddMKQ1FmHv3vrZuQJ7osqChZQUH5k50HE5Rb
	 AtntBWgJtUMDMmQ0uyLkoG6id0CAo6Z3/oyxB0f7+g/V5pmkm8S1WvQuC3yuIkLcTOBUz
	 2Xjuqlv3u3RGymZxbTLSFB3R+q3ohZKwTAGDkRwjMve83LYFjIbtqx8yi2U/iGFU6xmvt
	 Zq8x+QIQFvFRIccUc3gcB74lTyGOiKOvi5rR/5jJ1pK7+zlgCWDDcF3vQq+1pgq54jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4HOYCak;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74AB606A6A5
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74AB606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4HOYCak
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so316985a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969692; x=1797574492; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ay0OmhA1C5bSiLXhASo1rt70t5QljTfu4vb+ur+g27M=;
        b=l4HOYCakJiml+51X8qpmn+APJZTzl7tc0T4BGmN6jspRAv4pXVf70dtk94Q3cDksgt
         GNjUq1N0vQhI/rvCMpI94Z6kd9goIC5w5HYTxkj+2cWpmuUpLb9cS9zFfIaCdikFEm81
         0k7PDgj00N0dFpwIeCkjk86V47shtS+DYleTdGIA/Op5ftS7EQfWZamIK5qp2yvpwJAi
         s5D6z+R0qXXgnR6mbH7WuRh+4E0hGn4+74Z8MnH2/OHF+94HyZcj8jgv5NxNTKoozM//
         /x8IFRC4OxGfHPG2W01sg+KgTJ7ejRgbT0BKUUaCXt3Y4ofqOX5noas7c4Yru2Lkt3+9
         5ekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969692; x=1797574492;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ay0OmhA1C5bSiLXhASo1rt70t5QljTfu4vb+ur+g27M=;
        b=OsJFLjV+QbulQ4XequC4pcYAHY3FspiTr9bqeiCqhdv0pI8SMZ4jVA9w38vL+4tFst
         zLDYc8KMVUryjaD0RMuTxetULYzOybeZyK93xnETsegQzXs3t5nBM8uCA5KHAMsv+soA
         d0h7389fqcohd2ZOqVzEsPgV4fuJer9FtT67lyHuIF+eqgJZ9T0yPd/Bc+qBkI1Yg5XE
         TsONLRAaxC4MWCYxhuRD7jYcepuBrUJVk1lwRkEEv+ULyGpp8q3JWMJQqbHPS5jpaevt
         v13vFm/jFJj1gdMzGWMgMf+9H0/R5sKH9RiiZtjY8HwsvbDcRemYUESL6U6Lzo+s8xau
         PKEw==
X-Forwarded-Encrypted: i=1; AL+hErG6oXYSV0Aon04McN79giokxxNBqmL3jouGZTSioluw3TFRVO2rz7hkqZyGDVWTYyGnTQZxPDjjIVSjQlQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/af96bGXd5YP9sVal0iYcDRJk9NSiLKuRGG93DFeJu2Zgi3q7v
	R2D6aKpFfhmNo9Gx8HRkMg/0nq2/wvTChWGqmYNMjvHQfbswYHraIoQt
X-Gm-Gg: AZFdTZdnCVaHv2D+XxTimGU9WxeSmjUM5gZzPzTzN0tO1jj7onp9QmcZ31wKbYTOQYB
	aAGcb++0jQJHIyvfSFzqRXUQy27muX2TyvffkB+aJh7u9kr53AlEQL4VZu/Z/zgCarb9Ek2fAM/
	v0E95CNL7M7QSI0YgsBEcRDpTEX1Zw1Yqcycbiiz49zGVjEDu5P21WmRYh3eROi9bpc6Wh90BLA
	0gRvCOECy9Cliw6fCaZXIRXrkJtarfaxdGOb5DEmMVEOsv+suQeSEBcb54vYSCxyHffoJH01v24
	s7sg1UjjhT52SqXcji2KuxZJ+4n5XThxomquiRV1F7gSELoaK4hWGX1MWlrzoJsXdOdTMK0BLgE
	GfOejyn5danlhyiude1eR3i/6SCDc2G8+1eZV5Jfz08NTX2bI/2TPUcB4aKXa8/dVeFow3pyDWG
	x89+OyA/T9TpBoHa3BRmIqYfJbkUrtEnPdkUrQdVtFqYqFi+F44l28BZHZmvjqxblCXU5gBBH8s
	oQLCXlrvqr4/e1xo7MoqcNp7pTxaWHta9TI8SkSicMRqFbloZeSERkPm3Ul+Nt1yEA3dsUCuYEF
	W2k+1oOLfigBEMAIvbnrh0ViRO2jmIKuSCuaAePTftE113nfhdZ6iV5Tp2XFRqyXPFRh5neTcsb
	pE14uIrF7kmLoYnZF5jZNTF4wZgbrdIkt8yc=
X-Received: by 2002:a05:6a20:734b:b0:3d3:ae40:51e6 with SMTP id adf61e73a8af0-41f31673f3bmr1601893637.26.1796969691978;
        Thu, 10 Dec 2026 22:14:51 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c8b55esm721300a12.22.2026.12.10.22.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:14:51 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@linaro.org,
 christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
In-Reply-To:
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
References:
 <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
Date: Fri, 11 Dec 2026 15:14:47 +0900
Message-ID: <179696968787.51584.15403150573113214875@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ulf,

With the cluster idle state enabled, pressing the power button to wake
the machine brought up the boot menu. After Linux started, its boot ID
had changed. The previous boot's journal shows "PM: suspend entry
(s2idle)" and no corresponding suspend exit.

I compared two runs on the GK-W7X (firmware 2.18) with the same kernel
Image and initramfs, no RTC alarm, and about 30 seconds between the
two power-button presses. With the original DTB I saw the boot menu as
described above. With only the cluster idle-state reference removed
from the DTB, the login screen came back and the boot ID was unchanged.

In a separate instrumented run I kept the cluster state in the DT.
CPU 6 selected 0x4100c344, and the diagnostic code substituted
0x40000004 just before the PSCI CPU_SUSPEND call. The Linux suspend
path returned 0, the journal recorded suspend exit, and a power-button
wake brought back the login screen in the same boot.

This narrows the trigger to the cluster-state request path. In the
failed run I have no surviving trace of the argument passed to PSCI
or of wake delivery, so I cannot tell where the reset occurred.
Attributing the failure to firmware in the v3 comment was too strong.

Best regards,
Lee Youngjoon
