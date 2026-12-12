Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087382;
	b=tiEY/g0HsxoCozIJU5KK337Tua46Hrm1mFxDmTfFhxNp8vR9xHKs8gvcsGLn/YFgBiqq
	 JRSJPoJoWz14bKWWXo4c+sqS/+xqMHAgANPlSdRLjjcQSUON20YjQyPDigxNu6olm3bkx
	 cfoefCMNMK75DHStxHd3My8xsbxpjGsrru0ZMmyn9SQXyQoU38hwhXpHKlqYohjUfScCk
	 Woq9g7AdeqFTlNJmxN6XeclINaKSJA6oLN1qiBufhtla9i4iidqYzvok3TPQoWXkbeTmc
	 f5sZ22rHY9bF9Q7DHApzP1dnyQFO9INSHtF+hZJ47M/PprzuUNaH3jP8AG42X3NUTHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Rw/zESvXOop5nragUwD0du406Ma5BsNg0v1e47Y0h7w=;
	b=uIZsg213GocpxfkYtuTGFwC8Xxp5vbPj4EwltLngi7QUzaK2ompU/Yu4jGVB15OsAwrB
	 ikEw1DG0j5wuJ4pOr7GRhkCHXfZ230MHxS6BI3gFnVO6tevGAnP64f4/n7fy4Tb7H69Po
	 DkDq9SAK6RoEq71SCLYJ2cBmKhmio1BtuGFNbsmtYPe1cUgCvl1hlfLPERe7zbrbAPG88
	 fVHmEJx/1Swsi5xOy3xEJdzHuZPKaGOoo9+i+6iCLk09kHKOLwXhvDSO71V9Gd09p4Vk5
	 YSME/5IlSv421CtoKVYaecHq4p5EXtSn0+f6Zmrm7TOYEovceEHBqhr3Fb03/BA1OMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+xVfEGo;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E84606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E84606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+xVfEGo
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so1439908f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087380; x=1797692180; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rw/zESvXOop5nragUwD0du406Ma5BsNg0v1e47Y0h7w=;
        b=h+xVfEGoJt0J3diAEz57KphTZBwQepg+2j4GsN1Ko31ABUL7xckmuN+lpHlMlqEt3j
         Ltu9efdVKtZIvTGocw0MGyqWhptcSYCOnTRLACdOuxoBxphjWqyBJdltpaKJktXcEean
         E3PwBITiQll0I9j/bm+xH1NQ8FgwQgP1QOykiy3EIiPeQzfUfBmW4iOQ4GthNF3aA3i2
         wHSeP+oB28VZ7E0OLdvcRPAYhaXUYBlKtyW80J4bviTqYWPgT392jkMlKPkww4JINUPn
         T9WS3+Oo4kzz43eVrqeo12cKpjoIOATGfdtxjXsQXPc9prFQV1KKZxWCIMRgmQSiQ2Ch
         XpUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087380; x=1797692180;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rw/zESvXOop5nragUwD0du406Ma5BsNg0v1e47Y0h7w=;
        b=mS8W251jM3WMysLrfy9RtcRKaRPrmuRsOVgtEq7whwq1dBMQ1GO6xqoaGAgzuLBQfz
         oXS++LtDjbKjEnqwb+2VWDi5n/DGer9YRxhUD9yaPhHS/wgg1ul9BPH7AH6LTvjFBx6d
         InvLw4wfsVTPJjDK5WfYG5CQa97Fj87B7OPy+bHzfYBN5DAMNT3nSM9wE+xqpqr+Orgs
         HjznXft4hGBeyO4QNZ/GX2Y+7flz2MY5X/BCw14Aj2dzVW9QuAFUxB3In8tTCp+mWFyt
         sxp2x9Y8gE5RnRhl2J361RVA9i5irzjltdbiKdkyY/czfeJJEoBjrx855jhD0GEV0caY
         /1qA==
X-Forwarded-Encrypted: i=1; AL+hErFdoqLIf7IPdOZkfzh212eE66KFtei545XMRhJ12i/O1PQCNTru6UfUkZcQ8UTUM3pkTWsLmaVyjEGcvv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoHyDsx4tjvKJJ2XFdPUtyq/8sBtosxK6kqWz3OF7PFEqHAGOJ
	xjVRd/OGKm3i0kgGHxVLzzXbWqS6Ee+4i+6NXpc4ik8iPVSlpBV8Pehk
X-Gm-Gg: AZFdTZe6QFsMnxyk/66kyUAt3liQRaELzs7evFykVaByBNhX3qYueTiy4WOS6jXdUvV
	E/fgAEidtwcbOxQtp7WDOcoqlHO8w0/3RAw4iaqkJ8Ix/4o0R/g17i+AJ7KSJwxEmS3qQhtIlZF
	s9qSGS48dwnx+uXyFYpY4BHq7mPlvZpT7dlVIxXKZEFf5D6PdNJZHkg2Wuo+97CG86NxJw23R/4
	5Mjid+iMH86nzTCilcooHb9OgcbV2XTT8zUDPPawBLHnY3xZPgGfLC3AEmuVFoLJ8+08O8jxzM5
	yTSplGqUWwh4uwO/jx2Z/yLQsIE/0TVIDDdKb2P4OmXZn8iLH4MuHo73kLXpwR2CtwaPv4B4dZc
	jCE7q/pjqIbX24TeVDFsN5vLp+Ej7qNHTRPunDjwexXMYVkqzu+Fh1zBiZOSdUPcss3krMzMmQF
	1z2DIrv2cdRCJGidEEFBYDuo5iYs/BtCiS1xZtlw0OLaBC1PFLWtegQikRvkMfwWhc2H6nWJT+9
	njc7vj8EXkA5Vf4/pwUDcnBRCItPgUbbaTE+kYrNZJ3geQM3rWiVy0XlVKny6wh7fLg2L2G8ohN
	Nhz6t5VgrdghNeIuBbpJUxpb9ehCzMd4CbiybJIBGvGYD5X8jopNUwowEqCVmLam3IqVqIIKxGM
	4eG+c78VXVLbk+a/m
X-Received: by 2002:a05:6000:2309:b0:4a6:4862:28fc with SMTP id ffacd0b85a97d-4e5572ea5b3mr2127877f8f.7.1797087379802;
        Sat, 12 Dec 2026 06:56:19 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm13214303f8f.9.2026.12.12.06.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:56:19 -0800 (PST)
Message-ID: <6b1d6093.11635741.f2518.c166@mx.google.com>
X-Google-Original-Message-ID: <ax1gkGZJkWPr8W7P@Ansuel-XPS.>
Date: Sat, 12 Dec 2026 15:56:16 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: qca8k: hide multicast addresses from
 "bridge fdb show"
References: <179707898833.2592380.187092426537116975@gmail.com>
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
In-Reply-To: <179707898833.2592380.187092426537116975@gmail.com>

On Sat, Dec 12, 2026 at 12:36:28PM +0000, Alex Guo wrote:
> qca8k_port_mdb_add() loads multicast groups into the same ATU table that
> holds the unicast FDB entries, with the port set in the entry's port
> mask. qca8k_port_fdb_dump() walks the ATU with a NEXT search filtered
> only by port and reports every entry it finds through the FDB dump
> callback, without looking at the address type.
> 
> As a result, every MDB group on a qca8k user port, added with "bridge
> mdb add" or by IGMP/MLD snooping, shows up in "bridge fdb show" as a
> static FDB entry of that port. Running "bridge fdb del" on such an
> address goes to qca8k_port_fdb_del() and can remove the MDB entry from
> the hardware.
> 
> Skip multicast addresses in the FDB dump, as the b53 and mv88e6xxx
> drivers do and as done for sja1105 in
> commit 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from
> "bridge fdb show"").
> 
> Fixes: ba8f870dfa63 ("net: dsa: qca8k: add support for mdb_add/del")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Reviewed-by: Christian Marangi <ansuelsmth@gmail.com>

-- 
	Ansuel
