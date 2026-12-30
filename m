Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631495;
	b=T6UcEG82O6K5Z8SeiOjCyj08d9EROWkydE5gEQbrFK7ixecsfnZAXMTXDqj8m4P3RhtX
	 6a0higvqzu+dKgbBHNjMQt6HSPBEtI8jynDSRd0dfWctqPjhGBdE0cRFEN23/Z/0CS/LM
	 BLGE/SKiUCa7MCF1fmmxQRlSoL5TUSDjNWIZdBssVfGJpS/SHjVTVPykFGBHA12pe2ibV
	 l+mEp1/jz/4lQGF44H3vrAk76foSvY3Ia1kWTeMU6Lg/6lXXcQDIL6zvHJGT2pe2GWehL
	 Ea0EBNKpEOcoRlIcguFgrGTpuUpds0k3SLpglzD5HDlgNkPkbPQ2YXUAkxHjOFcw4dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
	b=IFa2RmUFAHLkfTaNRF6hp54QdNyoJoJFevd+nVlsTVS7dgwUTnFBnVUQ9lS+60MNdJ9h
	 o2S2Yvgi27ciZNyM0F7cDoSlwXtlC8JRT7JwEkMon8twcQSFB69XiL8gjNaBLT3zwRNWh
	 4sPYwFDk1Z+hdF5OTQOO+Hu+4nXMzTfoet4e6fYvKie798N17Ss4yM0Bpai5loQDQKeuC
	 MwA7U2+Ni6qP6dGgV9kmgBC+e6tMpjfJDI4qC7TFWosgtExDxtjtHBK/doolmkQ30ZDeX
	 3CjSXm1mvfnW7X5OevF5SSQO2Vl8Mz1FLaqpRClpoH+9g8FVaGigSb6cXiW7sKawQ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAiS3ryK;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61903606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61903606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAiS3ryK
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ab487eddaso2094234eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631494; x=1799236294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
        b=OAiS3ryKWup/I2RschtaD/sSae838OoJ8hIB/08IE4j4cVuvn1sAGeSvsHnMrTNBdn
         nJn9HKwx8HyC9FC8G68WEKbmDdWhiUEhrlDIur539Z7m1P+9qxghbPD1XZKZ3algOwcq
         Sp4AZUj6NPMGdBHRzFqb7hMHfPlsh7rKnLH9VPfGA72aRXvQOr0GTLnBtn8a31nwxHKl
         lhqFV7mYjv8jt8BwFT2pS3jZc4xSRxGWZOY9vLEV5722xb9tT2ppCeg4bgKz9bSjTK7l
         fDdgxzv8AiOKhED477Qt7hLAeuKzw2NspmjsrG0/fz6FMq3kWXq/lMA4+f6L5+kw4U7T
         PBkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631494; x=1799236294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
        b=pSx8ivHI11zmhNe6xDP+a8pUuLGlK6GxR7X9m5IS8AYAZv07SZLjT+a1ANAS+83zj2
         0rd9M9k9ZdgDkrzRGt0TOiwSIAx+B2pXPbzpTnrjfyBr1xnjGTV0XZ4O/aIC1yb6XBwT
         b/qHpUw8dYi9Vfa/OEdXWZRQ7+MbaU504VWxadLb7d0OPGHoIJwFPN4hysnOakHe5g12
         1+L7S+7oLY4uXlGFnvKP2WiO6R7lK5L5iJ1e7e5KKXBWn12e1zlbeswhurZHDzfgZk+q
         JN4vY6i6/abzndlYhnhlUeCf57UnVEvWSBXytMJYRncB/Yc52dcdqgg5URSo6gfqayBh
         u1QQ==
X-Forwarded-Encrypted: i=1; AL+hErH354cqhR4QH15Q6s4f7lwacCZHElatokD7yUgPVGcSqvl2bYSbW9kzzN1nbIWOewlHhQ5jxKPnJioCtwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2v7ezg/qN9lUKXB20uboPQ/Waipslt4cBRjM59BmO8ByV8m53
	6/nupTPAdxgpFQiiMQC4BMCGRLjbkeicgJCgdPb+8wmMX4EfWno6HdE=
X-Gm-Gg: AZFdTZe5FbHfl0CUh0hwjgA/vYKr+i/BEKRXixfbgby/kYJ0bUIxsoMfXo3T2ltYukC
	BKYA187qCwzgUPu06y5l9nds5y6LSVIlNwHrQz9WfjpJeQVdU20ou+pJD6iK6/92y0MLdcYr7Yc
	Wpv2VhCOCCo3AU84VQnXipGnQzV7KQQyP5VqhesKCHBebe+xhsd6PfkTYUgmJrtOIbHvLhcqrUe
	NDrR8NoJbKsJgIGR4GmFQ75FNJN7JscDjhj5lQtN8Ye1rW55jfsl4lpJ6iGqz3xg03OdhVkPiBe
	+p0xyuk3xMQAtJs3beeGksRdYgu+BW/NFd3uPSXFaOG/wXnLa1C7ZHFPgGXmlPyFbx9XQjp6udA
	C2LsF428NF46H+Ve0DBmu6v4Eierg18Ijlyf39UxeUcoDLQ4h2ctbrTMy1Zh3U66QYNSOsZPelE
	WcKj7NFkGLANO0+wi0qV4ngEKJ/rEjpnO1eVQ199ZydhDzuhNynfpenyuab1ej4dL0fSZU1IN76
	OaqXx7DfSQKndF3x72OLW12l3yprXa4mC/tUNNl4+Ie1nNEtiy4oU/RQ5QyAE+LbQJzlCUPZENZ
	0p/pMGr0KtlsbJNK3FMAE1oQVm+VjAGbcB/stMVIKHvC7SM=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr35000958eec.7.1798631494391;
        Wed, 30 Dec 2026 03:51:34 -0800 (PST)
Received: from localhost ([2a09:bac5:3faa:11c3::1c5:155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm84036987eec.3.2026.12.30.03.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:51:33 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Philipp Weber <kernel@phwe.de>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Courtney Cavin <courtney.cavin@sonymobile.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: qrtr: Don't let remote nodes change local services
Date: Wed, 30 Dec 2026 17:20:37 +0530
Message-ID: <20261230115104.41816-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229135304.454244-1-kernel@phwe.de>
References: <20261229135304.454244-1-kernel@phwe.de>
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

On Tue, Dec 29, 2026 at 02:53:01PM +0100, Philipp Weber wrote:
> Murali, if you have already started on this, please let me know.

Hi Philipp,

I haven't started on this, so please go ahead. Thanks for picking it up.

One thing: qrtr_endpoint_post() still passes the node from a NEW_SERVER
payload to qrtr_node_assign(), so a remote can still claim the local
node, and a BYE is sent for it when the endpoint goes away. With
955ca0b401da ("net: qrtr: ns: reject BYE from local sockets") that BYE
is ignored, but without it the local services are still removed. I
tested both with /dev/qrtr-tun. Ignoring the local node in
qrtr_node_assign() as well fixes it, which would help if this gets to a
stable tree without that commit.

With 955ca0b401da applied, the patch works as described here:

Tested-by: Murali Krishna <muralikrishna2444b@gmail.com>
