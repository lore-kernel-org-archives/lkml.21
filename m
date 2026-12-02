Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243378;
	b=IvegQyEwuPZAKU9v1fBiOsrmbvYJbovjgJ1+fkiwd7b5aIi9iSP+bezprnbSasoapJXz
	 HGzA5zotWvmIJNMnsJMUvsLzgzo8Lf7jVDfjGtbX6ecMfHy1nj3vVGUHPLeSJl7oDQJan
	 +J/fbMMMm5plGxEPf7iSQpBGECJ4z7yvd6Xu475CTQcy8pXv9z2DucRcrrVktSa4YUYdf
	 j6vU5FSxDJO0pOmUaa+E4sBU30TRc89UmKeqNnW2zEn+J3iwdvxI/EPGxoP7t01nU7rE1
	 TxXgJDRGUcrsY+xzpX5HKsSebN9uuMx/PTfMoRs8mBdMgGsr5a4vmYDbMQEP1SluJxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
	b=5TO5455WAbrlIQ9KyIsB49biSpmzv2jljLKiZD52Dvr3B7zha3IFkASF6x/7i5ubz9pu
	 Qi6MD7rNoplZrvasRSx7q8ZtCB6O9MvgSPSET7fE+43aTXXfuLC4MHhaSbPAC9h0Qlo6f
	 NbbnmxY43wy/bPUOI9YlDpAZRTkC9ma3lJApxo8dDcYXhjAI5g9TSBcaKYmm2z5MN7e+a
	 YGE6m2uq3eZioHWiP0BfhMTrQ6RCWoc0bhy+KOjF53Ck2SzpQ8u3585d2KSgwI5MqSXmG
	 eKJPCsS+yYciS+iNaHMWetk2l+PDZ63X31xOptzi98sO5Wz0Q4/LRArRmDLuQdxxbrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyr2mPI7;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26404606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26404606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyr2mPI7
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso16318355a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243376; x=1796848176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
        b=hyr2mPI7xy9kwa58SUcUY5kDLtpnFtERoxEbRyzCvRo4Db+W2GU7l/XkracDmqZ48e
         UHpfvt1impG1XlABnRsIvDZ1ddGboMcMdzrYTaP/0evsx23n3FtdlpjTZpQ81HYeMuws
         H5gYDp1m6qSR+psjnNpNJyT3ttxtkIwf2ITQBXV7JF4h4vZ395LAmNwEjfAhqu3joTe9
         oAfcAzApxosgjrMkYxCjo8k3WfFTKsw/CWmPx9ZDmJRSoeji4QD6ualT9JdsxfIBn5py
         vde69RuNt5DDMp8zG+QrQg8us8PHFIRYj8XVPNFeeKUWKmfA+qT280T9jrFhpmYC3/zc
         mm5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243376; x=1796848176;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
        b=eiIvBQpHZHThCJG5AMxjrpfHsd0EMGtIoLr4szUK0mDDIdk/eDut4Rd1lzfTQyPWh4
         T8C4KkoMiCaVSIVfYWbt2HMQL3bRgjtxlGubuo0QpUj917qlyJ6O0RpOI3bS7m7iW61/
         BQP5JOf7xZQwz2BRi/ZXpiZAnEyGisvOswG9No4wnFlFkAv0h93tOFI3cBhxGEQK6wQl
         H+1HnlYLlnGM+FLKvN6JG/hPFbm/1xFIQI8aDPASYsA+uM3pvVlELQqsmyiOQe42OL/d
         1ybZiovwkVwEMnDxNuHYZduhOt/xs00qP38HkS+BD7moHaj614j75JQeemHqFjH2/RdC
         dSEA==
X-Forwarded-Encrypted: i=1; AL+hErHo+FbvD/eXPslLKnwnVsbtaCu5XZwimLj6Dv+6EOuAXpGnuZyc3mkERHka/KLsKC8kCcRKDPoBQIJB1zc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kwPxjoQF5ecFy/ko6rHWzb0VCHEyumsaZIiTZd0OaD27UqUIM
	5wsbiv05cJtwXgSteAYnUSexkjBwPs1uJba6v8Bsqn50h/LwIt2Nbvbw
X-Gm-Gg: AZFdTZdPEvrd6iao2vIKEksHV84Lmeqc5d4WyV1TCf+k28PLEiA7UddkBMVhr9sWbZo
	ZANcNYMw/LjdhE1ZM18HiSwQYfa+DQRl1BEURCsvZSg3aShoZZrhhpmQ0ijz2YtvJlb/iVcJWcn
	wvPKAeTfJsyquB5nHuru66oLQUCXDytN/qPg/W/BNFB7pHCqXvZ8SWm4q6vGmwlp0fF3LxEVSdV
	K6z3HZy1dqGVlpEhTVgi7to40O/RmynVTUFRZM8SBN0hCke3Mzg8+ozsYY9mn+WKIkWCUd0Od//
	f/sP4TeO/ZDquG+Kb6R6s0FR7Tj/PZ+oSRSpH37iBFQpUaXqI0B0MNKEfVbuDkrIsMkTVWQEzbz
	xdzUupWXfTYrE0t8vKSX86osDPdFHtccA6c4CDF9clJubyE0vME4+uMBM2ITz03vKxX5M29YwbW
	cM16DWRNOSqZl9CebozsdZ+fZcJ2+XJ9XQUMP8cHDXFMykXgSFck/khuiPx7Ny7QjYwg2NZZ2+w
	m9aeYPECDk8FTFkYlEhOkYUHWag8IDec4076inSVuzvsXwiH+hmiMYJezMc8C1rdbvxIHFmGDmd
	TaZzd3I+0et4HohuvpMUMLPcM/TH+0MEjruXRdb8GmkqlW8=
X-Received: by 2002:aa7:da51:0:b0:6af:a64f:bd44 with SMTP id 4fb4d7f45d1cf-6ba37ee193dmr23011065a12.45.1796243376569;
        Wed, 02 Dec 2026 12:29:36 -0800 (PST)
Received: from localhost.localdomain (luna.k.pl. [193.239.59.185])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm17092163a12.5.2026.12.02.12.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:29:36 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: dlemoal@kernel.org
Cc: dm-devel@lists.linux.dev,
	agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com,
	shinichiro.kawasaki@wdc.com,
	hare@suse.de,
	hare@kernel.org,
	song@kernel.org,
	yukuai@fygo.io,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	john.garry@linux.dev,
	abd.masalkhi@gmail.com,
	linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/1] dm-table: dm-zoned refuses md RAID1/RAID0 as its regular device
Date: Wed,  2 Dec 2026 21:29:34 +0100
Message-ID: <20261202202934.665284-1-illofspeed@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <27d958f1-4ecf-4d54-9dbc-51fd11840625@kernel.org>
References: <20261201121037.366367-1-illofspeed@gmail.com> <27d958f1-4ecf-4d54-9dbc-51fd11840625@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/2/26 07:49, Damien Le Moal wrote:
> Strictly speaking, the zone size is *also* an I/O boundary. BIOs are always
> split to not go over a zone boundary.

Thanks, you're right. I reworded it in v2 (sent in this thread): the
point is that the gcd() of a zone size and a regular device's I/O
boundary need not be a zone size.

Thanks,
Kyrylo
