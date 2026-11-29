Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980337;
	b=4oUdSzyfdRXaBIm9WuGkuL7BnptfSu0taANyrwk72HQUzsGgCmTBBhe9T73d9H7Mn2Oo
	 4KRVJ+5A/mRQxONXyEyhPejUQGjIpsD7kNZk0rkubsWg/NyyD/roWr/A2bMIis7y0mxAU
	 kkWMtkHoXtzaTv0SvWWF8OM7o+To/DeOJiFSyKktTcF2LpV9PG5xOe3cFdayh5gktHS+o
	 R1z/AyVq33reHlz6nvhM+jpDy0GVUCBtBpM92gJ7vzUxfWG0V3kT2FnzMp4SCnLIOeef0
	 sxONm3NC4v4cHG/GPVRxeAbBH8hdLYHsFazm5jc/uBR9jw0qn/Ui7ChC5QRqrDxB59A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=LrGeTAksncebO6Fczbi2K30eK0BPuva8shne7eYL+GY=;
	b=OzT3WrdTeu887FOdUtDXBx7V8eLeJVPWQoNzsNkvl7O24b/Wbw3dUg5qCDaTCn8doHhr
	 9TlGLDxti7HPr8YCg9KSZZIz50OsTWwOVZoAgop4ICz5ZGV6kdl51xMKNxsUHRC0lgJoT
	 bFAdJ1p7bfamhjXj2P9KiaSeAuAKTz47jx9ax3KzRhN1mn8rDPwACPMcEspEgAyafItLE
	 0egZLYpGBiFXdZmT3w4+KkqKEsICcxBahTtzSAPZLtYD2HziYEYIwheu2oUK+3lTiIoOb
	 6HZBBTlwa78FpazcXiUzug5rE0YgQF9dLZd3bT8HMLQhXR3kTFUyIG98d/S5iEUrLsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qRfGqGsa;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E8E606A33F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E8E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qRfGqGsa
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4e2ec4b42so49661527b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980336; x=1796585136; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LrGeTAksncebO6Fczbi2K30eK0BPuva8shne7eYL+GY=;
        b=qRfGqGsavmRfVRFpdYo0hnfhqUo0IFFgWTxEstfFP7HAhlw2bF+Naygp/xYhmsjCTa
         IspE6cMTPwUstfXH2lP60C+Aj6xVNvBopnMNLYA7u0GPbyUKlLmygevKaWftEPQJK8Lx
         pkuSMnw5Yo/bgezLbzId5rCs/ER61HOva4qnQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980336; x=1796585136;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LrGeTAksncebO6Fczbi2K30eK0BPuva8shne7eYL+GY=;
        b=HYzVjXeXrYyiFlU1wvBJsUfWBknuOZQYkPsEVHegsk3XeYbzYz4JiQGvKu7tiuC6fR
         3XvgvghyWHTHBtw/3PvQqnRbF6qUkCOFTBpH/dwBrPpaun9zn8ASiWXkfI3Yo/AYlqQo
         ftl5iq33R958q6Nws32IRVRJe/6f5aQGdMVSf7TlPfHyVExZN3M7MyI7c5xTVm/yCVgG
         PvYOZlypgf41xmPjIwWZ89fGL8E/VMxVnjdi0J00LFs+vlMCN5GGWxbaldq/hUDfmhXw
         kCTU6frey7gO7tQyFMbgVuvGUIb0uTLVLesIbKoubz/jkX+Tw7hDcL7VCouJ7i1ewYQT
         +PVw==
X-Forwarded-Encrypted: i=1; AL+hErHRtsUIcxShRcKTVY5q85tKFREoONVk9qA6K0J1wMTl951XP8Gp0lEr55OXq9bBBoB/P4G1C4i+x+7qefI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hyAvHZ0hwb3oJxQZjjM96fOvfug/HES+nudQeETNGWDCQU1io
	5hp+jEonz5UnUoLsg2xC/om7wcmld6aAEZjcakZxh491eRr1Q4e/IF41VmTPVpiPG1Q=
X-Gm-Gg: AZFdTZdevOQftHsZshVJqXCWpxVLxXT5Nx19pN6xxfIBEFH/YEbDnszyg/iwihz2D/Y
	MlhzhO9CwV5X0b3xmKh7vMEfp2yml6AcfFmzrjXNoo6Am23xwy8HGq0HdTB7pd3yDuFUCNggiMu
	H6893lMWwdNFYrBm8ikS15thMhtk6+ECtr7DTTHIQOJOcNVEPMoIUBB+RF2S5JPF4P555b5xP/8
	aDHp2dr3HzSsjyrBdI2PiKSUqatTtGTIcXMcY6HCO/Wc3Mlzg7vC1dglL8QrVjNvDVh5NNGGZSc
	kNMJPQ1o3AZMgE8IQLCRvT+3ywvJVLmEE0SO1W6/cv6JtwOORlcn0eNuVXokSwfnrORxJRg+Avn
	riYbC3h8hI9zVGU7ANVd72N+F0UJr22g+CmuCl7Zyk0gcSMgJVLIlM4Z9i6GiSbi8ipZ0z8I8LR
	d5048IcoOLp1jSuaXq0p9c0M2PELAO4VOPrF/7xRgKYTbih63Cpir9xSoZ2pvE9kdWNPPmVlj5A
	XDXRqChQTHRU/76hZh7NTKbADdfDTQVFGB6caMegJFnAL05sUl+n62oB9aFJctw25a2nnF8y7R4
	pyE+aW7xQ4WdB0z20dqTnvRmseHwtKRNWOT3VqPEFDWfHj45lrjKXN5DQuIWcukZPaY0qvHZYmr
	9JnW8J9LwcDJcPyRXFjz6k69+74GeESfQfC4bVSC2f1M02V7qPKejtwrdOIsxeFWAiIRbRVICur
	NT+zfxhlOqCMo6KYjmkJ2j3lU90X9Vg6SMwIjMIY3ITj9g3VOpGtMBPqOJFDMx3dC0gAubslsRK
	y3RmjZPhgZZxlROo/FqEFc=
X-Received: by 2002:a05:690c:9c02:b0:8b2:bb94:8cb2 with SMTP id 00721157ae682-8b5204ac257mr126095227b3.35.1795980336313;
        Sun, 29 Nov 2026 11:25:36 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52035bd70sm121784097b3.44.2026.11.29.11.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:35 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:34 -0800
From: Chris Down <chris@chrisdown.name>
To: Bart Van Assche <bvanassche@acm.org>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Christoph Hellwig <hch@lst.de>, linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 3/5] scsi: sd: Fix data corruption in WRITE SAME(10)
	discards
In-Reply-To: <24cbda94-6ac3-4979-b2b9-2bfa6891901b@acm.org>
References: <cover.1795842371.git.chris@chrisdown.name>
	<8b760dc9733401f8fb5161877a705f4d746e1d32.1795842371.git.chris@chrisdown.name>
	<24cbda94-6ac3-4979-b2b9-2bfa6891901b@acm.org>
Message-ID: <awx8LsVh4NuBpHla@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Bart,

Bart Van Assche writes:
>That comment isn't correct for removable devices:
>set_media_not_present() sets sdkp->capacity = 0 without holding
>q->limits_lock and without updating get_capacity(sdkp->disk). It is
>called from sd_check_events() and from sd_spinup_disk() (which runs in
>sd_revalidate_disk() before queue_limits_start_update()).

Thanks, I didn't know that. In v3 I'll have it only say why the check
is made under the lock.

>So on a removable disk with capacity > 2^32 blocks, sd_can_use_ws10()
>can see sdkp->capacity == 0 and allow SD_LBP_WS10 / SD_LBP_ZERO while
>get_capacity(sdkp->disk) is still > 2^32.

I can reproduce that with scsi_debug. In v3 sd_can_use_ws10() will check
the gendisk capacity as well, so both modes are refused there.

Thanks,

Chris
