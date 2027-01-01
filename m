Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763166;
	b=ox0u+y3PBMWQVAOJAY0nIGYsfJ4od7VgfK9yw7SMUqG4sfMSIfuKTiQ6vrCBgjJypwHj
	 Z9xTDCkuctBFjlvcdv2H+bYYe+czaNeMLKX+crDG4jUmxKG1h6UqY6Uf6hdo+I0OBKRLH
	 4othaE7sE4Lnkffis0EB/RS+MybrYpE72Qo0DbzH/C0JMveZB1eif2XQOO7CxQoEXQuIW
	 EZykVBxVIvonqXYUlrYBVl+jFdkw1znF4AqsSrcASarhrAuFfwETeUyhkZPL1biSZccp8
	 QuZuJxGnNCASFJo25VNFvqmFWDrbOv5PUFXh4lt9Rsk7FIzpQZaM0jAijVzH7qCtfTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tt9IefM4tIyt0rYzfETf6dSET06kpBL+hK0Y7ldd6uo=;
	b=qmqQ+P3/rp8fk49RHOpOFI48z844KIbwtbWAKLt1McwtMazLMz17OaRGF0KV77VDO9/c
	 oQFg2Bl7EQClr8/5tJbOAezYTlGdGm3+0dSQwwlxhZxacl65ED5LqMGRonbM/+X4ymKdS
	 y+n+xi/spwopifUDhxkEZziYAwOLIGJsfqpiT7fDgU0nKR1gmflLvxkCQp7E/a5WJrWdo
	 4OY28OkZJzx5XcyMzvspJMHkbxkDq6f0RFj4m3zLpxCe/IlCLccPkdFhyP+5qtqLGLMe5
	 LodDijyAWQo0k1rcs26UOYFMhkyFY4a4q9qw2dVIdgAVxtaogKqu1HbY+HAM57U2kLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtkqPsXe;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96AF606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96AF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtkqPsXe
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-924a08243a5so55906176d6.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763164; x=1799367964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tt9IefM4tIyt0rYzfETf6dSET06kpBL+hK0Y7ldd6uo=;
        b=HtkqPsXe37AZx8EoIfAFnsGWYrF5ECJnJwsNEGaHBCx/TdDBxACUGFCvUGo89e+ZLS
         IIv5bVkCab8UcYEqYOGjfvEqxa75Htp5M4R5TeP11WUEi4/HwtO/iTCXFSblbZJbZH0p
         Hwwd+itmixHaDW5oLyW1KjA3ASLiLkamIyoeKeHvtxgrCZ69883HrbRz1Vx6sEgewQDs
         phxER7bP05rBozax73lCrJ3+2pQNwYK9H7ZOqdB7/oOMwDkYR47R1K7+zjZV5qFWRoRl
         DItwzviFk8nGAL+tkZBdgIWbFcUWAbOBCS1rXfvwtjHItS4mhwZ+OiiFr3EOx7SUCUGv
         UQlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763164; x=1799367964;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tt9IefM4tIyt0rYzfETf6dSET06kpBL+hK0Y7ldd6uo=;
        b=vw704jef0SAzU1IBZ7mEIClN0LJ9OhSaB0M4kaXQcYqvvZfi1sQF7LNjznE9nUhzIv
         jxo899JY1BryWsHhPvJJOeQA7Mv3vSGcAdUnAvgpZePS05gBbLXjdWMPnBvqN3p9Rxdr
         IrI5q0ysere3+NTIZOSo8fqbmx6ybDGGm45ZQIOlQjo+rpl27tRxsM3sFx0XOczMBKG/
         HWMTxElZbyKXIOJIrZ7bgOKv0dBtSrmGJRHhZZyesoewsirAq5fh9Qda8qGmp+UZ/WCm
         Ii5A9wOv3zaqX82OxzxKjUZK9MOiy0nUYZ9XDwgiVVvkixXkHKnv5OTVQYjjSL6mtVhr
         Kj+A==
X-Forwarded-Encrypted: i=1; AL+hErGzCALuVMyryonlZ4KVfn4YYPqkNmkbWG23xkAYZuVjVljpRbWk62pGPeEXE2O6b5F6PuRbNcnu34/UjA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGroa3mTrcs+vpIfPf3KEEd2ugnlCf1uI9m7c50GVIPgPIsg8J5
	FI4uj1317TXOYvtL/Hc8o8jshUCncbZb8Hhy78+vi1seluEBZ/dJlOY+
X-Gm-Gg: AZFdTZey7XD/BwFYLJeZyquOz3doX8FW3aBAiZI4ydRPCOBqWziRyxtePg8ivuWmO3G
	T21m3cv0jUt0VqnzhdFyW/04RE/qphucjnNviw/sbU5ecXeAUSzTUv448LlOn33Noy3dnBtsebI
	s+Cl58rrjoolqlvjZfjhO4WwxZhrz+04Zf/KeGYhUWr9XcOr0ksSQMCs3kAOYCe6DYV7ETTVNi3
	3yZywAcfVZ/iW18WpQBrEaSKvWAIEEKasVQohVXoTc9miDhE7IIrlnKoDh+rUFC/RJYqtpkDlaa
	HATJSG9xeZYHCoPCftikIHcROQznXhWLLSVIGUYpOIQohW3mGqUByZueqDw6eDd0aI9atsgfUFP
	ensD0y6H7QjJ4/22wZth3UrrxSOl3a/m3bSUWMgQH8KkCv9kq/TpnqbihsOVAl/OGhF2JlmlEst
	dAAe3YusNrrMR8LXogzxzPHOn9ZgSyoy5HM0K3+0N2Y1gL47iLOCvv82JTQzxpQbe6giufL8htn
	xB6yO8v9BGHWz9MOpfuK4r2vGbFmq40AEupnC4y2YKNvQCg7GTrYxBgyTDW82q1UzGnhCNELfuE
	7Rx0c8RnsYKi1ApQQADzsEa8A1dnvbRDgscAzmJENV0lTEkL3xpoa02QE//0HShan6sGc9W1DKK
	tZVhQoNBbuIozPQfx64mfc7Je9WCcmgzsbtqecRKjiES865YEMGYHB3baszdGWGfY9OUlIxYI9z
	BmKCS1uHKNV7es0T7O6tl3SRIztDLBhsd8YB+DNcrevaDVtiPe0VVd
X-Received: by 2002:a05:6214:19ec:b0:926:acb2:8919 with SMTP id 6a1803df08f44-926acb2897fmr54572256d6.50.1798763164570;
        Thu, 31 Dec 2026 16:26:04 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm182305186d6.7.2026.12.31.16.26.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 16:26:04 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <110e6dde-ed74-478a-9d8a-41a1aa558ff5@gmail.com>
Date: Thu, 31 Dec 2026 19:25:32 -0500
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
Subject: Re: [PATCH] soc: qcom: smem: map the RPM message RAM as Device memory
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com>
Content-Language: en-US
In-Reply-To: <20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alexandre,

This patch also helps on a Samsung Galaxy S5 (SM-G900W8, MSM8974Pro),
so the problem is not only on the Fairphone 2. This phone sometimes
froze early in the boot, when the RPM stopped answering.

Restarts, all with my other local changes for this phone:

  older kernels without this patch:   3 freezes in 43 restarts
  7.3.10 with this patch:             0 freezes in 500 restarts
  7.3-rc6 with this patch:            0 freezes in 100 restarts

There were no RPM timeouts in the runs with the patch.

An earlier run with the patch on 7.3.10 stopped after 36 restarts, when
the phone hung once while shutting down. The log showed nothing. It
looks different from the boot freeze, and I don't know the cause.

Tested-by: Olivier Pinard <OlivierPinard92@gmail.com> # Samsung Galaxy S5

Happy New Year!

Best regards,
Olivier
