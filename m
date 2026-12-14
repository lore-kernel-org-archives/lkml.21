Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251567;
	b=QixXz7kweZ6H521eWYd2VUfS8SXw2vgsIXtN0K+Uz10oZdNpELBdZ+tLOOpwiGtz2GXM
	 /vE7uPDE+jZ/aHz0vuxxiWoEI91Kfgwt4OMslRDSwDd1x3FqSW9rxRUlUfwcrCaD+qe8P
	 36hNtWpuNLT6lanBempKoJI2FXfHGjD98/JxVd3v92VYmHz4DJk1o15XeWNCmCFwvJuRQ
	 AG4Atnviub/oAkqHuohVW3VD+BugcbTWYASKpPrvcZ86UPfjEaNMPEEEgD4X05eHNr0hI
	 Hkjhmn1Fv/4JtNdRJ/9DY6t/TNljALsv4Q6n10TAdVLR5j9uDdiSr33yaIPSiz/OCWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
	b=GeDwZUZ7rOEdg/ASE6wLlZYl7SaewnRQhS3SJ9lvl/xJ0h5qIMRXCmjq8jsWlO8G91Ga
	 0bu6kGtvNsAlwNcCLazRKxVYq66Grgw3qQlukf4/914QN+URXpsFWKsV3eeAanV3EZzUH
	 Z6C8SODaJNms3qUdPMbJ6yxHxaCbq+qtuPckctO0wlRuVOFGkxUkOYKc7TXAAy1nVJMpE
	 PuLJyv5/o2edPWA4wfnD3yy1L1SpHzvYVT8vEPDaIlOcSkIJbA9u7ftyCp/Pv7h8Hunze
	 /D6MEucoxHBRpyBwQ/4PHVIQ+Sg+w7QLrGLCleY9JHIBMF4OJd6q5e0FL6c17YR1HFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5D0R2NS;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F3E606A68D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F3E606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5D0R2NS
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8551939eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251566; x=1797856366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
        b=G5D0R2NS6ZTQscqgH1x7nHKYFHfVpiPXvYD0aH4SpupEbPscQKCWf1rwZm7LIfb1Ty
         +sIe7Ezso/oJY/+r0mD9AiDkLTBX1JlbN1CvSCePuIQzCA/fBk3VwxWoZIL9Z1SMUNPN
         ai6FuQfy43KkRyHuqrb+vZx+DR70FXX2It3QN3mc7tkfh2QIjgsMikcLzHudx8Ej9N/O
         7fXaDyvTrbEC4dqF47uRKPt6ap+k3a9P06OQz9uAOkA2raAC/G0HJcEOhJ4ghSanSAfx
         JzHaezf/4nX9tplwECRo5ufdS4YZxHps77pIb36METzEDH6qPN9p+q0kfqt5VzLabhbS
         FFXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251566; x=1797856366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
        b=Z7svmpk6f+9pVNEV7Ut5XWxxD6p4zamuXk/qaquFdx5Q8w7Mkd9nWITcwdISEctUAp
         /UVHQWuWVQeVJ+gcacDNyHn7zbdFmYJG4qTJ3p500PfG0Ys9LBTXYQ0cZZKQrN22Ebnb
         1mZH6UXukAbyTdBUM0Kbsmlv/4p4KOws87cEKBGRYVK6Y76xUEE+EsaGJpAGGeAwJm3w
         hoRNNFX/Qi4QersXCYkvtj8aM5D4/28D08QcF4fqBBLntQp7lup8d1D3fDyDj1M0P3w4
         ixQdvYatB6jqwEEFFLyY4o5uFvwJdW9nXUQsASL8NmU7Ste3Z908S/31ZoV48nfFYNmi
         JoDg==
X-Forwarded-Encrypted: i=1; AL+hErEE3JRPrmtrcuxFWmnTAn9g+yXIEMVMp7B2CP+R7Q5pESiqCrq5ukrZpgO5dwUGPvwF6t+AGgxzm8ItA/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHveN2++5aQPe7HAIEJjIDdCgN3RireCWWQ2zfLaYSNdMIVSXBo
	VTo5HuRN4XOvV6hyVCu7VQkqJFNQAhGqwuznfAlgA3duRnkwha39wooP
X-Gm-Gg: AZFdTZfjj5+ak4JIFUSM/PxaFL7GkIQOjplZFY/zKc4qhUNafFwmkZ5WN/Y1jLFGrai
	A2FIg+fbpTbLEN5+oNmlcmrf4wl57MGyv+sW+l+tJG/LcMrYAKxaxUeyL6AyqoUkWv8bZ3R3ZH8
	NRBE8RZkLcuY75pQV4HnCIV8KJ+fKsowy7OKqEg38BXE5/L7rG7142Ut0vd2y3d0B38Wmm+DI7+
	3Xas9E6dEcb4D51AF/bhmGV5hjI6Q9EdcAj7zE1pZXTG+rPjrQlB9VVGW8zEE1NJkmqNXkhgHY/
	Nqlx5g9jkzARExexzoONB+IRgB1u7Y8RvfJkYaxh4CemEFgyRTTLc8iLJwFzAHkJ9sKhF8ExZxp
	eI1atkJfKGQEPMjV/K5hEE/tsoOzFCc6GffrAoytxsjCeUesHVRdSOqQs0qS0Iyt837veje/8Qr
	QVF3+4FuybeWdUgl+fmZxkgGN5XvWy2NmcZV9M7+TcGexedWiMuc1tLWbl38iFJqShYxQa0YT9S
	48TF1JzssixHypjmiEX4i89fvhuxv2EjjE2brqF0qv0z9vJrROHFMeb9kti7/vwMXajVANDNSCq
	g3vGoEgE9O2ih6pO8BZStg5N9KmsWagJlQ90+OMwJfkid4oSQupFxKpRl2PVu5Xsi7du/93Jndo
	=
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389fc90905dmr7844822eec.13.1797251566201;
        Mon, 14 Dec 2026 04:32:46 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:45 -0800 (PST)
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
Subject: Re: [PATCH v2 09/11] accel/rocket: add devfreq support
Date: Mon, 14 Dec 2026 12:32:28 +0000
Message-ID: <20261214123230.1896182-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-10-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-10-royalnet026@gmail.com>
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

On an RK3588 laptop with mainline TF-A v2.16.0, on v7.4-rc6 with the
series (two hunks of this one moved by hand, see my reply to the
cover): userspace OPPs 200 to 800 MHz, MobileNetV1 13.46 -> 6.79 ms,
the CRU selector on the PVTPLL above 200 MHz, the same output at every
OPP; simple_ondemand up and down with three processes, no reset. With
one process it stayed at 200 MHz (the default 50/10 thresholds; on
your Q2 in the cover reply). I know v3 will change this patch
(Sidong's point on the init error); your call whether the tag carries.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, up to 800 MHz

Thanks,
Weihong
