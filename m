Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617012;
	b=naVMzgMVyaBRhBjlSNwJOtGohq32b7MpMtGU/UXUAQIKVcvmAiaFz3YDxZRj0QJOKZ+8
	 fStnCa9pM2AxD4g4bhXKwaFW6Q0aiOgP9k7rIX2R2RoFzFuriivQtXfkofu/iStplQA2D
	 AX1p90v0E+b1M8Tm5rj0UQppXBJFdz766VeW9nVrF2I+kzFjzuaaY+s5hJsFitlnizk8o
	 THpeY2SQo/0p9rywW/s8w2JLt+8+hXiXhyMSsjp3oBpUvwvPDd1No8Ga96zgC5BVrkgiE
	 yU7y+oYMx/IqjjxQZDYLe3hTQOeCwX2zTZc24K7sMK78PuTkmez8c7A9TivGMqsR/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617012;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WiCSlt9EO/HrsfxwAtV6gMTu3OGO9FuQzO0CT9rqtlU=;
	b=Jj/A5gglZRYgNGUuH7++yjtVVFOo1TKLaJA7a+ZEmW8GXtrU5bJ80x1YgXjfQ4c47Qq2
	 JZ81BxpgN9yWx8sv1QJR3oAd8ZFxCdGBrfZ3caqUT4IY6BMm3ws5zLUCDTmQkz6gUa7mk
	 biSuqPyKK+fz/miN/5TzuRsbz/M9iTKcKZX7AJ32Lzzbdb5z4wHex52npJL8TodpInWmB
	 o+GC6Yys06UhxMOqmNNDhR5HGdHJ92hBdpzqOKsAUOhLRU/3F9R1yhPCTQE53fERTNdgr
	 iN0ymF2cYLFJCWra4U4J51jxyyuDQCVIeEAoUNX22Hy5s4lg3qwpr4/TIyjjOYJMxpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R4Qqiiva;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B3MB11Ob;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C370606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C370606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R4Qqiiva;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B3MB11Ob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797617011;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WiCSlt9EO/HrsfxwAtV6gMTu3OGO9FuQzO0CT9rqtlU=;
	b=R4Qqiiva1ziJUGFeW0wyxYF1H9fOZdNtOkNDtzOhfRmTVlAd5kUL8zV+0qpyDwHqflvqI4
	O+TDY8lUfhuW2v1s8nsPgUTIva/wW++Z7id1aUv91Sot/1j6DinfJFUrhu2EvDnBd+uZah
	o7P5Ao1YJkBlHSKJC1DA6mV2kkA6ppQ=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-BZ5CfJJ2O7-tBdhKRP1Wew-1; Fri, 18 Dec 2026 18:03:29 +0000
X-MC-Unique: BZ5CfJJ2O7-tBdhKRP1Wew-1
X-Mimecast-MFC-AGG-ID: BZ5CfJJ2O7-tBdhKRP1Wew_1797617008
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c55867a4809so239313166b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797617008; x=1798221808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WiCSlt9EO/HrsfxwAtV6gMTu3OGO9FuQzO0CT9rqtlU=;
        b=B3MB11ObvqQSBfP1iRKPdC7myTGnaXRTx1Pb5II+L9rFYfn+2VAG7mj32q2K0yScdV
         MQ6mg1laNRC2BtntU5j1oH0KaWlLaMF0M9VzLHxS2EyM5h8sUwmYvGmoOnMofG2fU2af
         56BddQJw3uFq9dsnIvDwAIMXyOzIdx/6NYwijrkd4UcwSOtLu9xXBNesbU2XLAv15zSO
         uXJKuFDDjAVaTS3xB5JO9zb8+w5dC/Hv9yODT6XCIFpbGDK7pa8qPOEy19jL2zbdAHaa
         LBVa4pwHykBTmoLt3Pm9nPrvmokLKKRrirfJLwWdJ6i/Ao+Ni1pNq/EC4cq0/sSD1Zxz
         A2Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617008; x=1798221808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WiCSlt9EO/HrsfxwAtV6gMTu3OGO9FuQzO0CT9rqtlU=;
        b=bcPgA2wExP2s4E/c/1zNhLtC0CbFjZxGj1VQVomL4XfonnryPS5fi7e63jFy/xKKTE
         1dDLpVOEYUxKyiHJxdis+FkDLNNHkbn+hZgiGe/Jo6U2iM7ZcvMlBT8DQ66YhN+GAFg/
         pqvtpLTLtcLU275d9C3Ydsl5t/chS3K4A160bhH6Z4JmuMB1pJ8ZfmT4pwrB7iaA7p9C
         NAnnujbgsT1MqE5s/xowRnshCOUlqx7EVnnayOVpB88n8HVI/TG0Hf7SRqKnWd/d7lvW
         BGzvP4PtwtpcBrnUbS57XFmwYmgnwMty01FjujXroQcEMwS3RF/SWRGRJAF8c/OilS7j
         Ga8Q==
X-Forwarded-Encrypted: i=1; AL+hErG99k8H3mJ6SMjYL15gz5q9Rqx8PIYo68qecw2Byv80nxqEWdTQTYJ6xND4VTs3kw5TK9hMoBW6//29jRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFljDwanJLZKskjZCd+2a4B5i6tLxLq8asN160ZCroiiVZDElHW
	1SQTeHpHKHPP1/K8GGgyhNAMSTNqmxVoUnmbgRYOt2/J4/mX5WF1dYQAJaIsBJv1HiNshHcsorK
	V4AXIb/uP408o1c+MZTDOWqEzqx/rgfEJxyAKUEgyQ0xWksEG0SjjEQmfNBE/wWnCxg==
X-Gm-Gg: AZFdTZeGIFtRR1fMCR3HURfwSeslPw1XnBcYNyGkBvsYNJF/rRZBd3yiPAsYYuj1m1g
	O9NFDtf94L45zs3dF7B/11MbOSRuuW13bTpQJM+DwohfS63lShS8qfK+Rs/NnfaePX08Ll/g+Wi
	eOEU3hXTPBqT6chFKla1RXq1lX4yXbjKNZxKJ3mBz2bEJ8StkJ5wPCS/MCaGbJ+4bH8WZJl1jay
	HAyDfiN3fzuo4QsrSbIiGeFSoMsrVKLkUsU0K+mrsdmno4DZSs3HGKEvqYDVt4XpzzdaApCTNNS
	s+W/f1D9vWDc60RMYsEYgcqMH2kG4rTt/Xkg0heTVPuZets9d2NgiafLnSkQ6OXHV8IUPOPBs8B
	JqYkigpOMNTxv0QfUtYTNxsO8lyrZG+X7S7TIi+pM3Tlcw/YREXBYrYgzV//PIIv05ixLoY9s1A
	GByYr9VJ7Ju2XKj4KhB6ybLgwiqCFRGXrq3Fk4jwufj6CV+KE5vEErUSV48WK60cqCwT7yo/SXN
	JwEcYcQ2ICDcA49K6ghgXK5abTFTj9e5OkJI4cC8NUTUiVaLqB54miI8YNev8A=
X-Received: by 2002:a17:907:3e0e:b0:c46:d493:501a with SMTP id a640c23a62f3a-c56a35bce7emr486122266b.22.1797617008243;
        Fri, 18 Dec 2026 10:03:28 -0800 (PST)
X-Received: by 2002:a17:907:3e0e:b0:c46:d493:501a with SMTP id a640c23a62f3a-c56a35bce7emr486118166b.22.1797617007841;
        Fri, 18 Dec 2026 10:03:27 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm286901466b.73.2026.12.18.10.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:03:26 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] ceph: only check the caps of a clean file early after its last close
Date: Fri, 18 Dec 2026 18:03:25 +0000
Message-Id: <20261218180325.4049767-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216-ceph-cap-idle-release-clean-only-v3-1-32ede4efa051@clyso.com>
References: <20261216-ceph-cap-idle-release-clean-only-v3-1-32ede4efa051@clyso.com>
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

Thanks, Xiubo. Checking for issued BUFFER keeps the early cap check
in the LOCK_MIX case.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
