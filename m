Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148769;
	b=A+OJVyPRXS4tqvG12E0Yxgz4PJX0S3SH6Om61Ub8RINDncfOH1mIFU7ILShZHyUxABWF
	 LKeo7LEypeHvsnE1CcH9/1KWH7wrAzITq8WfZORKcefOOqCqUSsqcKwID9IpSLe3YhBfY
	 aDXl4iwsLKyxBzMdXX4kP/Smc89K2nDYUQJCPUWylgWY/Tdxg0EnKxgdvp/e8h6VfoQko
	 1tphBByj131bSEOVwLIwoEacMfgkBpn9U1HsssJbf1nKgCoL+ErkKQvey23an4D96kCkP
	 eksDQgTslKGlkHYL/AkX8MS7UNwLKO9EsQnGOgNSMwva0jKw3HdMKqF21hkY4WyxK8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=quA15kYkxUraqRdiR1TaGaopnrXQuZGLADlxdyV1b4k=;
	b=FwMaPOqImPPJRtVnKcCecdqcoYiPFmSkCU+8anTQyTSzoa5TDq3+0ApysKpy2x9Ve1mg
	 x04oYn34feTuyza272WuovsBqdSeWfZFN6N8CzNSoYc8oxxnDuvWK9z4weaGa7yN7tw0A
	 Zm3hh0AxMCeCCY2q2tujNssHnysQhEgLfZ2ogkzmnUHeRWs3EbEBb7kN+imB4FnrwRAeX
	 LpSNUDZnMqx4fZURM/9IFKfwgRALduycry/ViTDmEw7uE2w/x5L3SMFQ0F0FuuJhPi7TZ
	 4VsR6y32gkPCh/v0dqsBZcu8zwI37KTNmctKo9m0dv3Q1F05qrAeFaiQ0CnLFXvp3sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoqmAqOB;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB809606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB809606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoqmAqOB
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso3984646c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797148768; x=1797753568; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=quA15kYkxUraqRdiR1TaGaopnrXQuZGLADlxdyV1b4k=;
        b=zoqmAqOBNAzESNTt1EHXL+tTZ2KkJYi/Rt7JJ8Xd2nTAlF4JLpu7amrzVUWWGkq1sj
         vPCRt4h1aG6Ae98ow3Vo1hJsB6TNLCRV7/Bf4qPWmjGit/gNgot5wLFexgbWAbtf7FMm
         I6lJyn2rJWwdm68T55MIYeV3NzjtZP0Vo46dL9vkD5fI4sGgh62w0uWswrlW1AuHlb8P
         wCFM5uXYwlRjW/3Ju0HCBrAEOj55E0whOJXB7ueTP7R9o7XwVIzbuTJ1AQtDJULIvfNE
         +en+xQcyPSA6W5NrIzQHx3Z+nQccst60oiTO1fS5ZgTScqvPKWFwEpkSrHmj/+fYPA+w
         UFMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148768; x=1797753568;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quA15kYkxUraqRdiR1TaGaopnrXQuZGLADlxdyV1b4k=;
        b=rl5/4p6CYoPOc9bgraDYLXkk+s2LnTvX26gmaMXXY1PQLnBR6iAf+Fx5nCr4nmYPCf
         BqvUarsCFS5CphZikSvqmtUQuICwzzK+AemlZfbdmJ51lK/9mUf0FeqD4mDmDID0m2Ij
         81uyA8hSZkKFdHxe7/x+fbwkj6PweEWZ+9cX8c2Dc1ZKYWQN+JZoQIY7d3jkiqp8Zh5d
         GPS9bnzpm9ig2HSKAkYUxxwNR8U15QvMXBBdHFNs+TlaE6boQuwCnj3oIGhswEBgHzZT
         N4wWpnG5eHsdjsea/Ai+XJb1dRm+Jp2Rsc/kCZ7N8tb0dtrshqoHN1c/c6kU58p24tGP
         4/Gw==
X-Forwarded-Encrypted: i=1; AL+hErHwkWY2lPfxnCl5uhHXoPC/4IBXvAFwEVevTHqlXsFYxb3ig6gdvY44NcWUdD5oqqFqcM4QyheLdliC+5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH29R88BrSCiVZE4eXUWlQWTbhhnZbft1KRe3WJfid9QKZuHj3y
	BWrynCjpqGK/M9JITyvMD4kOu0UCqVhDJd8cmlXt0zarfRAlXCuhiqjH
X-Gm-Gg: AZFdTZewkrIsN+D76LwgYseAvVcLF98cWDkf2KhSxFRn83kwwndhb7uov9FQ5dcoMkO
	J0Fd+8KuP3X62JmYqWiYEIO0GbzGz5jT0FzXocjePSpf+KPeBRqn2n+8Mbc3/fJeTRD1jLNrWge
	b1XMEXdn0AX5igjCOmFnbvRhvXrMFAADRUXOBy79CRPd6zaR9/C5CEonMCch1Ts4uQ9SoU6H/YY
	eAfZU00pUy0V2JpTvkaenjXO3aZMrd8BAHAPRhrfYUL/qgO9MsG6PhWOj0rSYqJI0Tq6wAse2cu
	VDqTkYNQMZ7LpMKcdmNh64N1ZfVFfsWTMgv5diaknPo4rVRHKgt+ZLU5S1SESluHxydOyqZQi2G
	v82xpySaGArxmIj0bhLk9orpWsDHbMg8gPY979hIaHY+8VyZUc223qvJ665XDqkzoWUY8P9FszX
	F0J17EiMobds5syRIr8r0deo814Mxlk1NAozQM8Lm6uA73HnVad2RvfJy2kIA+vKAkVTcFm9wz7
	Tumg70RfkJ4uEOsL8tcC1R7Op1I5bPwKZnIifgENpQ8Jf4z6i6eKsUtrg9KoPKeSSWhRgpJ89n7
	wCbXmDMV2vUMIvOBb44q0B+TclcXVfV614T/MoRljlXWbGmObTk=
X-Received: by 2002:a05:7300:7c0d:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389f640099amr4921562eec.38.1797148767689;
        Sat, 12 Dec 2026 23:59:27 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:66::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm20124069eec.16.2026.12.12.23.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:59:27 -0800 (PST)
Date: Sat, 12 Dec 2026 23:59:10 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 1/2] sit: use gro_cells on receive
Message-ID: <ax5QTsfRC42NsWEE@gmail.com>
References: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
 <20261210074300.10401-2-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210074300.10401-2-yanhaishuang@cmss.chinamobile.com>

On Wed, Dec 09, 2026 at 11:42:59PM -0800, Haishuang Yan wrote:
> ipip6_rcv() calls netif_rx() and sit never initializes
> tunnel->gro_cells, so unlike ipip, gre and ip6_tunnel, sit does not
> aggregate received packets when the underlay did no GRO (e.g. veth).
> 
> Initialize gro_cells and use gro_cells_receive() in ipip6_rcv().
> sit_tunnel_rcv() already uses them through ip_tunnel_rcv().
> 
> Found with big_tcp_tunnels.sh, which saw no packet larger than 1500
> bytes on sit. Tested with iperf3 between two netns over veth (sender
> GSO off, receiver GRO off): IPv6 over sit goes from 17.9 to 26.7 Gbit/s,
> IPv4 over sit from 17.8 to 26.2 Gbit/s.
> 
> Link: https://lore.kernel.org/netdev/20261125161807.88675-1-yanhaishuang@cmss.chinamobile.com/
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  net/ipv6/sit.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
