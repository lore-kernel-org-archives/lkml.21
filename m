Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942333;
	b=VEeuTHzdvF++Y+2pDsidxCKVuV/qm1qTZJmvkdWdDfnCKFqxcFOvp/kT0Cu8i7ySM6p8
	 gyTqVTf23z8sQssInzMPkHG8a8I2aj2IPw7UqYDf0si3g+VIPAxnqtd9axqaTCmewhtEz
	 648shLvd3za/43at/kAeoKTwz86edPe4NtMDoODfb4OX4TK/8bRxjXo+RQCXLVpTyqrSA
	 qvmOVj4WpvCPH6R4Wg2QKRSkzyBUKApiplcZeh0CBAKuObOuTjKidNGAWZvcUW+VjXLoF
	 bdTqbeelMxNfdiuIUYATfC3tiJa4t5j6BBSbRyoosJbXTCcRPlRIGBA34zzbjP2KNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942333;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=;
	b=qF9PBHRFVusfHbUxV2D3Rzz7UsjOA0UQ81Odyb6xuHBNUkZTX0FPjh2aDJ+cQju9hlCZ
	 mTTSrduW5mSCNbsx0q9j8y4BNx2uqDU6tu1gemmh2rNsaGDnfHCi0T2OuDSRUjhAPtp4X
	 Nk7+5X1J9qx91q+Ls6tcMfCACiykwzQBy8g9lo3w4Rj/vBBz/eqEinKjrOdvO4AQeWhnq
	 wLti7Vy5gcvMU+WfO30rvpHMyF22b1X9GLwn+CTmN5DXJX0tIt1bZv5pzqMiRFH0BiuQ9
	 auQspslCBfcdvkuZjxMinMccIcEaTVxglOYJvou8vG6xvczQvKoAPja3FvUigH6kodg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J2hfp+KE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F9TeznWj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A76060A2609
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A76060A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J2hfp+KE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F9TeznWj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797942332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=;
	b=J2hfp+KE42X+yZwVTuwPwfYJr7fjKntTsD5nnZVDk+qpuNAGMOktwXRUswVykFwbajJwvC
	ngqhqZSnisZB70RCVrEmP1DT0dQEIx8WRQHjjHlej5YIMNqswI7Sm6bhrK0rcIReBKWVuW
	DaWhXR1tjl0M+7qYB3y/+yZgfTWbS60=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-342-bsxr4oEyNNqL4nzsjjaKxw-1; Tue, 22 Dec 2026 12:25:30 +0000
X-MC-Unique: bsxr4oEyNNqL4nzsjjaKxw-1
X-Mimecast-MFC-AGG-ID: bsxr4oEyNNqL4nzsjjaKxw_1797942329
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4ba01393800so5601015e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797942329; x=1798547129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=;
        b=F9TeznWjPCnRHusTVn0HSJpG0BiPIWueuZvDQiMlO6pKjaedDyKB3uD1v1NxNlIooj
         TYnL5a1qEnCZNg5NAbod3W66eUA3CVlsp0vECBJd/D+fI1CrXEiCjkZaG6N2wyY9Ej80
         tY7GMb+eoZ5UEsBMKrhs6rUBpKAXEdysgHACzfw8wes+6IqVp1QG+QcTkTmRtedyK5tn
         aou5gyV6hgJTBCl9hFl7/X40llOqjbvTW2jSggP3RYQkZyNVzfiog31ZUP23hsMsahZj
         QLdWRnus7KjtAmNYt+Wdhd95OJkgsudMLIjqhT4t0dhn0Ku+iW5u7TjMJB6cGUPMlnOH
         R/YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942329; x=1798547129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=;
        b=B1W/P+H809HHWGgcc06s50aXjfk8Y8UbwvHhXmDu/BxvY0y83keKj5lfAyVg3VHvoL
         cJormyvD7YYOUcs7JAnfCTVZ4E7ciXZfbU/2cfqMzrqcl95j15FNLR3LBQQAy27I8oGv
         MoKsqFMxh7MAzFMdkZhSNO/JeNDfrUAyg2AD5CfD8MtLgnEMWhh/HynHTu1qgZeJ4Zr2
         yTHZtO5KxGhCGPDOgaxzWvXdK/YubAnWx7QETH/mistBnvlC2ALo/jw8nO9PbdOGfmLN
         z0PekQVDFgMVHuVIUCFNS3o+kZ3SjTyG7Ulz5+GFXBkAjNM5JLYJiXjcqcipURUSe85u
         1qNQ==
X-Forwarded-Encrypted: i=1; AL+hErEbIgMZ7MbOP6zr7q6gAAzeEROT8mKeZhVVMEbEzuZ1SOWUob5GX/zOtxSink5nMuSBZYpt+vn7mZf1P1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWIoNb8hbzyOpjaA1BSn/kA2N4bJ0g2Xvc9o5Hg66dQ9447Boj
	IjueKXwglyxamgiou3WR0vE1LI7B/lbNK41OP0bL4SuvpmeuADfO+vnZ2Ea+yyKc0zqCd4jd9Nk
	LZYl78wBrx/zI7zXzuFgiM+DKR5iCxu5Um0aGBAeemZkD6k8cdGVL9zwh3QJB2NpnTw==
X-Gm-Gg: AZFdTZdPTctYtZ+kwChFTPddS5DKImL7pFQN4xvCvISZeGWP4fNHVJZUPjqkCX6NGGK
	26ja0vraNBYkPHgSNtc1ev2SKfDVkwnUP6AYZ/VyxovO3z60NxjUe94v2/xN++IXEnnCnSS2zaa
	KhemSJFd0/IBFjX9o9G7oNKZEGi0K1xQTPjod4biYM94wOP3YpNv8cozitrcbEg7TrUHCYqW1RW
	zD3eHwO7Abzi/U4hRKox0vGGwVeuh6RodKcaOo6vB9tqwXkRrUUnF3dHVEBD/XeAA54MJjhlzC0
	SxPSEvmWdqoKkCZo/rhgk4VdqNCu9lVyQcRw5OQQGvKF/+NXhsqSkcxULLIISMd9hSHecbi8Erb
	XNcqb5p5QAXlkTbZ8TVy2fqtlOYZhO48ZfJBJGN3ufI99SMe4oMjhoI3IECcOVlmpPrmKPb9Hna
	yez0Lsjw4DZ+KxwP31yI61mCDOysTrB5SJwe91LxNfzcL10QTGJsWUHiE=
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr33751005e9.27.1797942328823;
        Tue, 22 Dec 2026 04:25:28 -0800 (PST)
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr33750545e9.27.1797942328420;
        Tue, 22 Dec 2026 04:25:28 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm257966115e9.4.2026.12.22.04.25.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:25:27 -0800 (PST)
Message-ID: <a2f3e37b-4e89-40a5-848e-5c4bf7a19fb2@redhat.com>
Date: Tue, 22 Dec 2026 13:25:26 +0100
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
Subject: Re: [PATCH net] net: dsa: mt7530: refresh port isolation when joining
 a bridge
To: Gleb Pesin <dormancygrace@gmail.com>,
 "Chester A. Unal" <chester.a.unal@arinc9.com>,
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: =?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Matthias Schiffer <mschiffer@universe-factory.net>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 14:20, Gleb Pesin wrote:
> @@ -1554,10 +1553,13 @@ mt7530_port_bridge_join(struct dsa_switch *ds, int port,
>   			struct dsa_bridge bridge, bool *tx_fwd_offload,
>   			struct netlink_ext_ack *extack)
>   {
> +	struct dsa_port *dp = dsa_to_port(ds, port);
> +	struct net_device *brport = dsa_port_to_bridge_port(dp);
>   	struct mt7530_priv *priv = ds->priv;

Minor nit: respect the reverse christmas tree order above.

Likely not worth a repost, but the `net` tree is closed until Linus
will merge the pending PR...

/P
