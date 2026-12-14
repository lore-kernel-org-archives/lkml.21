Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283322;
	b=G725qIPdKdpJhozUEUVgRqgiuJtdPNNcezLY51H/sTvZ+f4LV3+HjrqJATs+bLxS3ro/
	 x08+Sdg3/TcdmD5gj5mmj+qVYdPhE1qQOZDVpRxBvIG3EnF2hpRfiFGg2xGjNsJ8BSLkD
	 +NigAO9ZLpleJP7S73PAeOQ3ddfsRiTu0WOADpLX+0Ogo6g8+BAxjVELssSVRyDZIcUHg
	 0QrtRRCPLCzYX1ze4sTlKeXRARbYTx89iQs23lX2WDD48m0BBrtDgpn92A1VtZMGrIFsY
	 PVtmxxvd/M4sNtijVyw2N/eE3szkApO6evJU+ChbtYz0JvSSMdQ7eNr18hh0GaFLcZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RW05N69/SMj2zydkluicoR3MvDBkdGIfSMbXWoyBI1Y=;
	b=RMWAU7uiNIIY5MUyCqV54ibU4F5knYcKz1dr3q1i5V82xrBh7b95qeyDzUwYBUwCM7j8
	 td96S4+fWw90V3eLVbQf4rE4qLxq8jejMkBYV9D+v6mvQO90dCx+iQGika5XSINpSyLu2
	 Bd0N4qyFhLhDYy6rKotnEP2cUIFVLmxIghbY05BfKXqwSStCFAmy2cN9aTOXzpC236KJN
	 sU0IbP3RLtDyulQWKomDeKI7AGJCIqWB6NRQV+x+bbH3fQIF2sAjqLMJNBLXo3IY5MVKs
	 6UMyT1qeE4F09Wkg5JBNzDbAIziKbLgIDvjaiGUn1NOCs+8TFg+hy8/0KYsYM38x5eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="g/C4I0Ls";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20141606A326
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20141606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=g/C4I0Ls
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso1289eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797283321; x=1797888121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW05N69/SMj2zydkluicoR3MvDBkdGIfSMbXWoyBI1Y=;
        b=g/C4I0LsXAt6NP8QYSkOogA+XIhFkb9nDCs8jxsAeJagFmaren7Fcdkq5fl9AicGqM
         rrtfvXSyPV6OIRbKQBOVCdK5e5foX1qgdazDDOq1K3QM5SY6j4V8mGDLO1n2Jc64K2Pa
         +XBbS3Z21SJdi/AOrU6K3ZO1n3mHf0nXl92Lu3M5X8qCf+LcvEoHrwbwRXmi8tLC9rlo
         mFlsVZTRfkdenvz+ZxcCUXhgoXVyxGqm7N39jPt2o9T4zMQqWpsEc89iaQHl5B5O+xD6
         QvBlW/0SXJLI0esoePEPlNnqiKcCHtmmY23M3NHeol+Uwcqf3GDMTSVlcT4O7mhoXakO
         3ivw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283321; x=1797888121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RW05N69/SMj2zydkluicoR3MvDBkdGIfSMbXWoyBI1Y=;
        b=JAnlGpxAhIyN8SjMmTU7biDTKK2OA53i2XVRgMVl4h1sRgZ+aR+1TIMkt2ECRZEBI3
         F9tgMDa3CMUOyTHIgTMIRUB/yOM4+APT2/Dr7quXWF6pd9Sz3Jhlxp7+TvJJr2vEw6SJ
         aA4T1oSnTocyJrXYbGAjt2zBuwaJOPmPEylk06LC/7mmiukjH+NcV+lrV7bSmVXS1R+8
         j5SAaQv7Db0xGtM+S8MAorQMpRUpKwg3qQXE7+Gwka9dhiCnmbEmk8Oaxerk7aT3a8h1
         dl7E/nHuFp1ACBelBQQ+h7Snk5v0lHBDW6EizjIhuBLUCkMkwyPMlq70FzI9nxgJDOi7
         OCKQ==
X-Forwarded-Encrypted: i=1; AL+hErFGwmSUtZJQvLX5QRlh/MHgXeyRuMqh9mDLMGvMyM2c0dGZO8TMZahhOTq9FAXysXa+6Ukz2rzbUK3EWtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhVcB4CNC5XyKco41sOxXB4clxJbkaYiPqwZDHWa7pv2ilBc+x
	RGX9vaXK7Mfe6Mdzt6AxamVzWwzHfyV1TvsxT688YRV8PMmHHxJVezS9qfUkOSmKj0o=
X-Gm-Gg: AZFdTZeMf7B8/qZ33RGNCsp6jPdt9cW6AAnRQk34M0lWSenHdYZ4ypjaXw8Ke2gHqEC
	idc6Wquj15nAVMx3hxiWbRZAbXPpPAtYYcWHFwiw2b/l0KBALNlk3PySu42/fXOSDTBUJWBI3WM
	tRtd57D9974K6m+BmpjBp2CeA+EgoaSHZivxTWoNONwq278n8l3PREs90A5/qSlLVq8YUqe5taW
	kfGvOPBIVIc06ETWH2ViY4TX5PhQq3Nt4gK1a6GNVl6mvflrsYEHoNdRDNjckfWDj5mvTx22w1h
	lii5WZ8e6OXlpUdOslj2Au/ScyS0Ut57+2NposMBxkRo9GYC2gb7yw54EZP4dHHdYosSYHNKRxQ
	YSeqF05OvBo6g2RelVgXu9MFNx/nP6bhi60t7Z8vorssghqcC9ubF/HVIsf0QjpkNuE0Ntta1tF
	XzzueLwcoMXXer+8PXcQsdwsExzSG4Ua27oep4bBYXPf+bNZs0Bn5SrnupsS0DqIRrTrFQFQwLk
	tjTDo15DkKY9SdTpUoaBcbU5WhLAwMrDL3ceoOPz31/E3IwPP0ugVCJh6K7qFGwX27od3Dwa1o3
	FSUg8/utDNK8ykQF7fDF2QdU3oRK1/NATrsC+WceBeR8iBpsgoESqxH5SGKL1w99HMBxg4krM+k
	9d5IwksFzUozIAafK1LvG5xMknY0=
X-Received: by 2002:a05:7300:80c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-389f6411f3dmr10361393eec.21.1797283320978;
        Mon, 14 Dec 2026 13:22:00 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm30871756eec.17.2026.12.14.13.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:22:00 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	willemb@google.com
Subject: Re: [PATCH net-next v6 05/12] amt: forward multicast data over IPv6
Date: Mon, 14 Dec 2026 21:21:57 +0000
Message-ID: <20261214212158.1960711-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179627239875.3146.7780779712413401386@kernel.org>
References: <20261202043200.286260-6-omar@blockcast.net> <179627239875.3146.7780779712413401386@kernel.org>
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

On Thu, 03 Dec 2026 04:33:18 +0000, netdev-bot+sashiko@kernel.org wrote:

The DF=0 case is a real gap against s5.3.3.6.2.1: the relay should
fragment the IPv4 datagram first, and v6 did not. Over an IPv4 outer
transport such a datagram arrived in outer fragments; an IPv6 one has no
outer fragmentation, so it was dropped. The v6 message wrongly compared
the two.

v7 will fix it. An IPv4 payload above the tunnel MTU with DF clear will
be fragmented to the tunnel MTU before it is encapsulated, on each
tunnel's own copy (the MTU differs per tunnel), and every fragment is one
Multicast Data message. A packet with DF set, IP options or GSO is still
dropped. amt_v6.sh will test both DF cases.
