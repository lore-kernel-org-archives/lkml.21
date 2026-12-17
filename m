Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473193;
	b=W7rbzjL2MJU/BMwUMHPTjQmek+srVEkPyZ/hsQUash7tqmDNSWowgrmPeWvX3fG65kz6
	 ClYWT3o21xvV2RyUZ4TTl5TB+SM3Y5o5am3mBclkVK2K4oX4ct6sdqITJcza6Ve7sZvWT
	 SgE3GKWutSHKMY8PtlKRxzJmMGywO3s2YxnPducE60hTz52Tzz5E7Xd+DUuxK4VWCoeyG
	 PDSs39gs6gJrGOK5p3hV9AzmgL89FlCJvzO45yib/pW+cp9Su4J1Xk9wQDflj0ayYLk+t
	 U0uvVX6zIYN3JIPI9TXqu7FsggjTncVPqWG23YjyuUkESwTmHqizAE9HIS2rYRNqJnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
	b=RgbH7Rbyr6dq+gBsbtHPhaR0bfW2pNT+I66buUOD/53I2W+tXUfeYEaznK1UYH3A8Gx5
	 6EMlmWrsqfA22xve7qy1AFsdjo+xPbxxXBepeB4aarI/TdtE7cnXVjvxvD7S6AZBJ6zQC
	 EZxdwyaLoLq+rcPmg8mxhGBBihBqrPLzduqKzZxDXE9yizIZ5Hl30SJY8SPSFbdPaCqrm
	 2FtKMlaE/UEjdBNZTN6PvML/WIudnPNHHyO2V+IlA2Y7+tJFnqNsudkErRi2KRooQZzwi
	 LcLjw9soZo/DeVsFX/zy0JSHoucmmAdPJyJ7+lPFAH8H6wRIR8/XvdNd0VYN7XP5n+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N4mEE3l/";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE568606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE568606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4mEE3l/
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so539966eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473192; x=1798077992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
        b=N4mEE3l/2zHNBXWkirhd4F2zjQvLCjW5096SQh1WkbGGqgZpy9skl5ZflBuu44VmY2
         6EdkDDaCE4vcnWAMD3TKGA7Zq8TxSL+W+eXsOlUChqVzspHKafUWA63ffYS+Ou5LbRF1
         2dl7jPdV0lVSk9BGnBE155YC25U8UwvUsm6x34MWD4rFgwrA+amtWcR69TX/5WvVdJWT
         +mm1BEy/VILTlua+6G0xfqCPnDDJrw0ZZYg33vpedzLFrgZujJ5o5pHN1fwW55RncRaj
         IjXEDimAS+932FWUO45pf/EAWfbYeyEcK5DxUC10KQfwsZrdQk4l2SCivW6oygzN30W6
         1CYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473192; x=1798077992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
        b=a3YQgKXXNq+HZ6cyzttzoylw5FPOLCZySEjlJuqHwOjZxmec9zFxemXRKWfSGq5OY9
         i0MRWQMbr6H6x0NdRd7QVREm9DIL8ECw/nQ2knq12hNvafeONl+hxhXDsinkZ4qUYumI
         9WR1ZGj0BE/vlok6DHTZ9l16EstkCa6+pObFvlEPtDzQHkBzckFC38q0h3m0lZvj6jFF
         lTu2ezSiqLgOZudms+O0nyZrsVrpP/x2//+8zcLC3/X/hTlMsgwtbsi0FbWLTTHZSUXs
         hYP+NlQNBXeMjEdwu/V+ZGne/nsXFYzIAoWC9rxvfftwtjcaXTiGDVB8zhKX/f30VTwD
         fndg==
X-Forwarded-Encrypted: i=1; AL+hErE6SgU1m1LTd+nEvnoPjzK7bVdvejL5tAq3j2q5IXrFiQPUNhmy71v8ShyBs0Be9c561tPN/2FXIA2p+so=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBCUdfiCuPIhyK3Z7QlQQiehSHYWAjb+p1dlbf1RLoxvRhxtFE
	Ea5gtsH3yap0JNLAhIebEy4iXBGLHMPD2l9yv83/a+m8mRawBtwbzLU9
X-Gm-Gg: AZFdTZdm+BgCcJ7Hx6NqI6M7fkDNHvQXbQVKDyFgJF8oPPVxW/mMNmJd+9ItHwVTDTo
	WQDyT/l60De7/n26oKzEYPNg/+zh2XbE660DDTzpg2j5tw9ayAbd2BaoztJqdtF9JSVesmoa350
	NsB53ffHYxUasDild6AyDnUw717xECCuYf5dN58vDlY48LYV09LtClmkkHvy4SMkJ4gWTExod+1
	W2Ijvrqo25OJKDlWDpP7+NO0YHmMqpDE68wjDjGnEYKCQZxcVVeUwnCSDOq/V3r1Dr3hNyVM0xj
	xIvJxzjj9KGjPqL5AXE6mC7kz2pjt6eDh0/j5SbGxGW+6CeOHRSlv9c8YOH0RWlD/Nw8d5UrIwk
	d7K5QCZ4fLUHLVY4C7/HP52gZ6H7hxTkkpxfsoegR+xZZd9lsjVnQds3wRTppgEJ73LWTo3RwbS
	cg4swQhar8VT+2MtIC4XO2Se8MCZhfjmpFiWHIWWhMzUVMRuBApVH6PC+0QUauk0chMK33iLEf1
	VJ4wV0qeiboQYBhx4G1ZmCNiAVOr2JKxfVtsZjtnHzxLleJLucO1kMFsTOGt8ej7Qfsixv8/VpW
	CanaWwKGBwn83knT7dAjCYH3ifsh2bqxpWkD92T+1vSgIBELFj2DCjJ1ztOPbBYbfSq3T6bPAms
	TT/pgE+u8w+58ODOcmeh6
X-Received: by 2002:a05:7300:4347:b0:386:8d2:929b with SMTP id 5a478bee46e88-38a72620864mr291733eec.23.1797473191935;
        Wed, 16 Dec 2026 18:06:31 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm15762476eec.12.2026.12.16.18.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:06:30 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Date: Thu, 17 Dec 2026 02:06:06 +0000
Message-ID: <20261217020610.2225085-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216-scotch-richness-b5003fe6564e@spud>
References: <20261216135757.2179563-1-weihong.guan@gmail.com> <20261216135757.2179563-2-weihong.guan@gmail.com> <20261216-scotch-richness-b5003fe6564e@spud>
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

On Wed, Dec 16, 2026 at 06:44:43PM +0000, Conor Dooley wrote:
> Compatibles should be for the company, not the brand.
> Company appears to be called "Gedu Information Technology (Shanghai)"
> not GEDU Tech.
> We typically use the website url for compatibles in these kinds of
> situations, so this would become "nanoland,.*"

Thanks, that makes sense. The website is nanocode.cn, so I take it you
mean "nanocode,.*"? Then v2 would have:

  "^nanocode,.*":
    description: <registered English name> (YourLand)

with the company's exact registered name, which I'm checking with them.
2/4 and 4/4 change accordingly: "nanocode,codebook" as the board
compatible and rk3588-nanocode-codebook.dts; the model string stays
"YourLand CodeBook", as that is the product's name.

I'll wait for the rest of the review before sending v2.

Thanks,
Weihong
