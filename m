Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321441;
	b=gLZCghuFh503fdmqwctH4kHoFyWOc3fbL4h1Avar/lpRz1RfJO0xPZkm5bi4SDcd3aAG
	 TYtKQDPpi3tfBE+d5Nt0twusyeIoEgE340Ca8H0XAty4Tm3E3ENlvsKgdq29zQoQOiLju
	 52FpuF9OTF4IWgyyHEO+k3V3LtAWEGOGcTT8SBEXqHwVMOhd0nV4zZVlQez1/GWq3zDgr
	 Kc12trP1OMItSrulU3k0GgZ6ML3SfabV3J4vgOGe+4ZRNoH1xofOzZ5iMbhDP0qQIOVpI
	 RB5j55yR4dExrOL3UlqECimsuqxGQBABd+1oDabAsxRxfOuUTE6dhOBkBcAqxO6Knhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qpDUTaaQKDzgM7/DjtF9xv7ZB5jwQ6/rr+/NXaITkoI=;
	b=Wqe13JrnCg67Yap0f/HpflITBIYhbBvwnSVB0PdLrk+GWT9bZkctVwx8PR9oYpnIY5eW
	 HGwrsQX85HBiBAzDgk5iUkqZ2+IAcSarCMx4/F+h6WAtlsE/AF1+pBuPrj+n2FRJlEnEL
	 a0dxcT2Xeg2YnynOfve8YYaqvm+qGK/IgST9RfyCUxpU3yE2tgNUoDf6At10vUY/i8SzX
	 4QNZSjzwkKWto9vWOncr7Y536fLZhmJszNJP8ocWhxXpedPjghBKE+eUh53khwmBioKWB
	 bkgpC5s243sj9CyHjROyekfLaiOv43vPZVqkGqD38yUMfgDf8d0gLSR9Jiq8gp2FUlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BF8kHO+6;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE31606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BF8kHO+6
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so68931c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321441; x=1796926241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpDUTaaQKDzgM7/DjtF9xv7ZB5jwQ6/rr+/NXaITkoI=;
        b=BF8kHO+6s18RAzilUMVMMNwb+ChJSE1lP3strcU81fwqUIr88DQzDKc5Y5aos7PLBM
         MR5eKvFZ6SXZg/Mp9rWUS7nG79wnwH9bvu2xkR5mNiwThRRW2eFxmW2/RyDB0z53tqrN
         oHSpcbqAdOQpA9fs1v8bzsHUseZYMsXQlltdXiFnjK5ZAB8xTyLwr9aPUnNBgoBNCx2S
         SnBCF3ZVfLOlFUCGjc8nSDFGDmYBVXZ06qFiVfVwWVvyRzLJ+eIVaIL9mVlOVaEwc5n7
         qFRU3Hh+m3Arx0jttDy6cuVwAqvsI6NpX1OXuZ39OnoOI35FU9BqOcpy9rJ70PvYUCbk
         TtfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321441; x=1796926241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpDUTaaQKDzgM7/DjtF9xv7ZB5jwQ6/rr+/NXaITkoI=;
        b=Re9PLga05PnhspFKCJsEkY+7GCXDJRQymeSsDO5wjJFw2qkjj3Hp+ZWb+fHOLI+t4S
         7SNAwhvbFrEvn8KddxXtGMzFR+i2RPqRFh+dWbxnKLcswvdYz3GV8C7OExsViSIESjhU
         v0L0b/bKcn2jBZFemqRCwMwxKgH+P0j+ZChB0ETNIUCGZvjtDRcVp45ZSd/wQUcSO3Ce
         6qCnO0pf8jel6d5XcfQG8eXVWQ0PeIHsJ4+BTHMXy4mythbX5LodUKnJzW54oeWx7+YQ
         Dj5odgVKAaHdmSiR73IhdUStq8oCM+vkNZuTtth6KXH3JoXKT99Ow+SyQF4n/g8KptGf
         JQpg==
X-Forwarded-Encrypted: i=1; AL+hErEgj14u8pZg1FlgBOgtB3SCXKdd4DVMpEqzCs7cEJtX5hO8gyhAH/DD4SsiMpLz5Z7vEfzmef3XPIecx5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sp5sAXrlChKp3p+W7ZL0ZA06MImKXLUvY6flZtXn/BK73Omy9
	6SXZRRsDfuBqA1efr+vn6yS0Ohsq1BFD0KUUGslMURCl8jVu/kvRsOUct0DNkw==
X-Gm-Gg: AZFdTZci47t10c9QzMIpEYnJcyoCeS6V/2ef1nIlK0RUVdKOBd09KdUdtqVTQixU+5E
	Z9sK5GDofeErp3G1MuBj99e7SHTzSeU/aLaLENIM9vBtXkfMqwl0jApO2TvLn77CIRxaj4/AOm6
	f8/VlrD6pVpab6ZOGA/RN0abJaboEyqtIQDlOT/WkxfYqu475ftmfXO1m84pMMCIhsKybXoPAZu
	Rm9SFcuXXk5HkbcVHW8GP2ZDOKEqOo6sQuMz8eza2sFAZYekwO1izz59e1LnbXNIPU9faafK94e
	AdFd0zqe22RTWwUzRhLza2pfQec7koIQryTlY8EIQbLKpmZLVjJ78LGL/yKvHXSesj0zQz5Ny2C
	NQIHlVrm709JIcWEE/L9G+bgfsabrgE0L90ACsuCcK/xA38ZrDIHs/A0Me8FDT6b2jsd9zYcL37
	/v96nCQmxsheoILzKh17gfY1Ys4rAC5S/Yhbmk1EGHT1nz3u1Qd82tSP3D/0Ryyr4BwYkVWK9HT
	b8jV5boHxhrGSkH87mf7N93cqb+aeN/CTVqqpEs0kuAysoXIf9jlJ8jPe1PzwDkZ21m4E8QoZFJ
	fHE+Ult/8Nhj2uIOv9fr3aIVBvku9C74VmEO56Zup0Xpbk+nLM8S
X-Received: by 2002:a05:7022:b181:20b0:1b5:d170:5cb7 with SMTP id a92af1059eb24-1b5d1707ae8mr1554746c88.12.1796321440413;
        Thu, 03 Dec 2026 10:10:40 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm163419708c88.14.2026.12.03.10.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:10:40 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: broonie@kernel.org,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH 0/3] ALSA: hda: Separate codec read status from response
Date: Thu,  3 Dec 2026 18:10:12 +0000
Message-ID: <20261203181012.5208-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87zeumtgjw.wl-tiwai@suse.de>
References: <87zeumtgjw.wl-tiwai@suse.de>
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

Hi Takashi,

Thanks for the feedback.

Would it be okay if I combine all three patches into a single patch so that the API change and all affected 
caller updates are included together, ensuring that the commit builds independently?

Please let me know if you have any concerns with this approach.

Thanks,
Sreeraj
