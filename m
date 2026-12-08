Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701248;
	b=1F8OfYhnCOJs5FU1Aja71+O59SLjcqYe2glamSDdBSFm2PFcHkipfoqxinNZMI+UDJFs
	 b0JMO6bLKx/uavHUIfw+fbGh227NaZyNpK8ax1yoBjV7PUdloEpF5wwZgFJx/di7It+7Z
	 qUJlDUm61E0fMcICINP/EZlAPx0dVepz0mqUY4VazR+9NqK7AKOabqboPH0wRstHDBUV2
	 enoZ7x/CN4Va7gzJEgjJAngcX6WWZGtmBYVTPdi51aWGL/5g48bv+BWclLRWGzrwini9x
	 tY3lsaimdK54X1SGH9qGxN8QWJ0OluLGRS1nO7ERq8g5p93KqafcralUrUqFFoVaaCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=wY7S9+MhH9XVij9gjowgXWarjAoXw/hACnnTyp/o0+M=;
	b=A5aHBBP/jkcu6/3ojtWTXPN1sKnB4TyGfL8GrR1H98Ms0YWWnkJWsYtUe3B8YUz8fxZ/
	 c9T3mKLDLoCWPxp0MzXup8p4OQU9e6JiGYQznecyUeGnEymS3syJJEaOqrBzm1AZisezR
	 a03nDKWNiw6sfodm7NlHizJUaWihbkkti2tqMH4I+elcwKuFAceOjpCjGOaOG9vYA32Mp
	 sbVTaTYFoQ+lrqGGQhk11n1yM4u3P1kZx4/hfOZEvBOlrnblh63MJDrvmpRiIrR5Ctr1t
	 u0vSjszL059xC4KW0HZgWw9OZlBW3y7H0Nftkt66V8w/Q103Ff7ihgQyFmhgQtnUzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plRCHjoC;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61020606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61020606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plRCHjoC
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so5763639a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701247; x=1797306047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wY7S9+MhH9XVij9gjowgXWarjAoXw/hACnnTyp/o0+M=;
        b=plRCHjoCcV+mr2UvDNYVwdsyIRrzxRQ67PDeL6JovQiL98N1tp9tAAQj2yOo3BTuUY
         PN5YFSgSOTs9EtZkuCB+x2EJITtG/EaTaFsdNlPD4YxKGyi2oLr+40FsEZvSepE9YQx/
         pBcHm3PNnr6cUonM1qaoeLPPp8RCZ1DWzWd9IQ5c/pGLE4OzOwLHCbtzcWvndPBy/HtO
         COAFFEEtZpFIiIijiLQABMaJYs1xaog+2+A8ZJkBdqWFkVDJ/0ID2flAAcrtRTF1pRSO
         uprIye2m0XH1BlqU01PHWtIEhcI3WBY1JahBk1kbetgmghPMtQNLSI5m94w83f9Ecx+V
         95Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701247; x=1797306047;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wY7S9+MhH9XVij9gjowgXWarjAoXw/hACnnTyp/o0+M=;
        b=yVhbX/sygoetFJ9/J6cZ3R3tzmQnsvYV5pZ4toleOJxjI6puK+yMyWxB3KfMGNuT1i
         6Ykf9vNtGCpWfVh2QB39Qq5LajLSjEPliCeWbUWLrWQngUvSmsMUBKJKWycXV+augpDQ
         6R5UVMIJI3ZvC4ZMzZ31NbU6QC5D930EfjgAh1VVEoNG3qJNuXwCqtPG4eYowthwEbtm
         dlZJE3WAqITcjTXDeP0M2MA9sa+/eFTkhS9XAF8ptO7DjW1rH/+OZjJQyePVe/wySJ8p
         Yc8/3BAujMDmV7x/XmwmhAU/wCrfrAkY++ec6cnTOPdaMoJnGRLmkz1kBgtJ+75YTYX9
         VsPQ==
X-Forwarded-Encrypted: i=1; AL+hErGWv0oVY6D5qdi0JkY3ojyb+BWcel7dT3mBGnAT/FTmHDzKfIEp0b1fpo8MxDLWTsYiR+nSdCtWjtKzoBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKeC9HjYOTyKaJ+a9116H9fDmMvJQLSJ4PE/pYY/OrWLEI2CYb
	/W7ZlCLzN2HF2+q6RyokePtapnFAsYv6LXSEw9fSLWRg+I4CUVdJb3rc
X-Gm-Gg: AZFdTZdqPaWVft99pMdyw3PGIlDpHxMjx/4n2+ymEoNbddKXqnR4QyKQceXdKLlPjoT
	qSAt/gmkPSJTudMOWeZmvNQ8eRgAL7UxQQ8utXDPb02zwyvmy0tf7OS4Mwotd1cBfVoob0aZoig
	XtJrS4vErXJrouAExkKZMfKfP5rpyY7kAl0LqpPhqY9hXXRGSSiOG05sBElIQdbtbZO0SMS5xlQ
	1ci2HyU1DJcjSHRArYseaXIWJ5bQmYbBpAhtbDhxaC77qUBNkY/Tn0PZVbhAYDRnyK6w1cgQNKL
	pL7PQ7MJHUDHHdqklpcMzfe2/9JsTqZeSRV/ELn6jxuEj6AHZmQO0kkvYlhXUhvnfke6xnQgPSd
	Mb8ohE67VWhCCSwBXLbWfmOv95CSWA6LEWtnvUdLwdhYKLP7XBuhJYr8GOHEyCdv2uXBzFQxZR+
	KYmWMDs6y4qYge38OT6hlx2tEeIpN5w48JJPapQP9ZCx3HoNGvUgG320cxkONBNQ2JOCPRk92gU
	vrlSeWnETMfJo+UCZrZbJde8nE1ydhqT310MiPCNudDYZTUbcKm6fW76m39kiEbNKP4v+tRKuE0
	K6KJW87uhwFmS1uphvD1wGiqD/fP0vSI0LjMzq6YrBhs1GxcKPqv1R/sq9tvil9Onfj8j0+btXU
	=
X-Received: by 2002:a05:6402:5410:b0:6bc:a8dc:54d9 with SMTP id 4fb4d7f45d1cf-6bcc192c276mr6957053a12.22.1796701246664;
        Mon, 07 Dec 2026 19:40:46 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:44 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	mvohra@vmware.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 4/5] ip6_gre: go by the inner protocol behind VLAN tags in ip6erspan
Date: Tue,  8 Dec 2026 06:40:09 +0300
Message-ID: <20261208034018.216108-4-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179630154270.3146.6100860750270294903@kernel.org>
References: <20261202123613.1708463-5-littlesmilingcloud@gmail.com> <179630154270.3146.6100860750270294903@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

I confirmed the PMTU issue on the v8 base (3a3cf3118f1f) and
repeated the delivery-boundary check on updated net-next d61ae230f2f0
with and without the full v9 series. With native ip6erspan v1,
underlay MTU 1400 and encaplimit none, the limits were identical for
inner IPv4 (DF set) and IPv6 on both fresh kernels. These are full
inner IP packet sizes in bytes.

                       Largest delivered   First dropped
  Untagged                          1330            1331
  One 802.1Q tag                    1326            1327

The advertised MTU remained 1338 on the fresh base and v9. The earlier
v8 test also showed a difference in feedback for tagged IPv4: the
base sent no ICMPv4 Frag Needed, while v8 sent one advertising 1338.
Retrying at exactly 1338 bytes produced another Frag Needed with the
same MTU. The v9 cover and patch 4 message disclose this remaining
PMTU issue; the series does not claim to fix that advertised value.

Thanks,
Anton
