Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251569;
	b=z3zdTTGw7sH54BjCBwdaBU1igXv9/e94B9i221UJ6LObRiP2bR3hJKDhoRRZsDjogGfQ
	 rzCIz/RNTEQPSaMg3LJozSmah+nTVAiVDswXukcRykBAMVjH8vRh8qoDBCCTicGIxqCHl
	 u5xUZdnSN2oWKKc+Rmqdj81OTm1toP1GKDfktBBO2sFGM57WUVHnnWPoOBe58DctRvH5s
	 l/kowNqJlhabIKKAMcfB2ahg/SoBRvN6pXTCMhQCWCWT2FsrKSb2gJbvXPleAs9F69z4u
	 fUS7c9WR9QJE8Py6oEvPfnp8kB1CADYG35imK/IPAG8QSatoyKs4Ufxu234sO5awQPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
	b=ZTZpMbRdwXPv8wHSWa1IOHQ51yiXr6ZTGnP155zE4SUaZpbHxzlhj0MRjZCYAls1FxJI
	 sBP1ljDqw1S7ZbewxbEjci8NQ0tk6QT+FAvxTrUqM8csnzIwOmlqonfv6dv8ZIvPwqGPg
	 za6CNmFNK5Gezefrber3R36h87B9L/DxPXaqHxDQ7UJeMDkCUtDVnelH496lvVFIIkWlK
	 2+4KycKhe//WEAzZjzOC17RLtBU+EilySepuJMHSAne4n4HWs8pnVqgZJICl5kFIS8Mp3
	 HNVtP4kQxgsnCYisgh51PGiaZhTubLxpJBtleDL2qD3jQNYbfYiNl+Mi/QJ/Mbi+onQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYvXJZgZ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA875606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA875606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYvXJZgZ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so8162899eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251568; x=1797856368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
        b=rYvXJZgZPJU20GIbjTbTqcFNPPWED6u0Gh7j00qoFhk/BX0IKZDrGN3vtJxLLuYkHT
         HLVyzYDa0q60+jRasn4PMw85Hryf/WbCpvZkWXAx8ZGTXVv4JukhKVBNXdVqOLL/ezLZ
         PA4O+Fyh9ft6jq0a4mO7HJirWpji+OUXqGDz4xd56JULMAllePgoyzM6FV5pf+47zSNK
         1l1oT5746WXl/AvaS5RI7JFo8ql6CAzo+jIlZKCeFJ44hsFNWpaQxVTJ4eAL1uwvbBpq
         +yIm0SkRBUTxv6lw2rrhraPGMHe+045kBGccmCucxvX6FzlfIzRNCHE6U1KmExn6Xsdk
         VesQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251568; x=1797856368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
        b=vEa6nUncA28yd8z5/rvzaUL8jtPUU8omQxRYRAg+RlFsLoP1H4HY+7EW/0UkGXXiwA
         HuqJUSWn6v08gzQl2NBfpPez7dUQrtiNoVFiZJi4avdv1+nmU9yfZe84Nx7EtiMcQ+PY
         de4gf7DH7v1n7asxCqGCbFoKseA3i3Zj0ijrroKo9FeJG3LmmuV+TKVdanuq32Tu9Q66
         T0/uwb9JjdruXuwgCXl5lw9vOqK12D4SjYqE/77eK6JpHQwFrwsYTtnU+wQf/lhE0pki
         f4PlgDcWHTXr/VXcCe/YH+MGhvYxWcUjWjlpZsolx7HpcJjnOUi+1jNfW/w7ubLJxbZt
         1Rsg==
X-Forwarded-Encrypted: i=1; AL+hErHdo1mXJ63idjmwGj037DVF5iTYSARYB1F/8ByvHRR1efus1pBKkPQnD7X8sRbzPrQ9lbr13Bu0Ois6VWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAF7Ba7MIHjy5ZV1ad0gkZLEgwIS+vI6xlmUUFHHtoD5M2zh/1
	2hjFL/ZAe+0QR+dJFnsthiFDMY2v+4nJIzjUKx1KXsWFP4IQZkSKLxP+
X-Gm-Gg: AZFdTZfG4p7tDx4bezfsuobfx5q2Uozt7npCV+RIXK4XFWmHs+AJj35Xm0jvmhQXb5Q
	hKoKpJSNEbAn5S1SozidnaBeE+eElCyP2JyCqyn4D/7u3TTfJ00araLqpJ5dzdy+fSrhTPI6P5I
	z8FwFySd5GMQ0D7XPag9nzQQi/lGAdLKqYYVqhT2eIJt9mDt28MwjzLWI8n/GLhSYGvvj7Z8ARQ
	/kBCXqcsHOzQ2Ee3tFcTjPgou/LRvr927yL97joXaidA4tH/gNT5OTiYaNcUDh7WejZ1lrYE1GK
	6mGB6ZD+xZQV5QsxP08kU05qn+deus3jRCaiIQ6xrX/jW7HMjbLA94PCGASELfv3WzSoQIRo429
	kT0V2BGwxjpAMdnxEl+yueo8vCQBi6mhqhnQy5XkAPsKInLXtyq1bl8hIeTeMdfDujbYD6veu2f
	8iQ9zHsnnNJKDjqGzfF2Z9NugT757fICfSoZ2wvL5DAlqRdGP/5RKOgB7lYCYwY0ziMusmFO9f5
	+bPzy49etT3QBlrjTN76iT4LJY7tTKXKnAhiiXmvYCl4QdlPqX/SZUHtpFKPCJ1/fp1hWYHl80O
	BSPT3ODj2aSArfEFLcu+KY1u7XL3Vnak5x/EX0VnT+TLuLm/u8GV0pgqzGOCFBmUf3E/nLzE5BA
	=
X-Received: by 2002:a05:7300:8184:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389fc93d683mr7765596eec.19.1797251567680;
        Mon, 14 Dec 2026 04:32:47 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:47 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 07/11] arm64: dts: rockchip: rk3588: add an OPP table for the NPU
Date: Mon, 14 Dec 2026 12:32:29 +0000
Message-ID: <20261214123230.1896182-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-8-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-8-royalnet026@gmail.com>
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

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0: pinned at 200, 400,
600 and 800 MHz and through simple_ondemand (which also visited 700),
the rail at 700 mV for 200-600 MHz and 750 mV at 800. The 900 MHz and
1 GHz entries were deleted in my board's DT for the test and not run.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, 200-800 MHz

Thanks,
Weihong
