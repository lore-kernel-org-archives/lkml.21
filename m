Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289705;
	b=Ww4mSZ0ANrs6NLaTgn/knYEgbkXOOd7J50hrkaldCZudWBC8PK4hjWvHvXl9JOZfW2Gh
	 4TBv+hg+KouyVxecAFD+VBIxelCUxQ7dpzxSi/GyUfc0rL/oxf86K61aW4pv9MJFot7J2
	 MW7mRUxnBK5L8v+fTzugEUM+qn40Dz/PzDFmYiDHTsLXa9sdi3DB4dj1Oq05aLcdRAQO3
	 YOHRYJYzSBx475CZrOfzxbrM0DCgY+pgdm5Z/692Ya24aqCzAI7f/3j+94uXvd5AmJlsd
	 z/8jzhVew//ax8yfhiQ92fcflc16vahle+kyj7PC+iCfcHXJ83WcHr3h62XB3Ccu/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5gpoMFlkj6uEKKUTpX3+N5BoQEpNdvRrQNHXknd6Hus=;
	b=CePC48GiM0Lhjt8k61VTOfbF3s8LgTW86jLGPsa1OuzFybPrDhdL015Nl9tlOSkDD5f5
	 EoGrwxncvtudgzB4UPV0YxC4lzlpSPjJ5sAUSIzTqAMa7oS2T1oBxrSIV3GC61tZP1dJ3
	 s+lN0prS1l2nUvSKL2VoBwIL7IEFlRRnzTvk/mYhFyZEN68rJh3YwtZdZXhfRREyfDkZj
	 GDj/OGc8PXlTpq97ODd+TV1S/faKg8Hpdzuhyrr8xyUFMbzPZ1AEdUbJeze4JGgf0VCTL
	 tsYF/9ywDOE5l8sCeQQugsr6AlR7+7AqQWDy9c0tXCjW6PQQB6Sdav+O8qxY7Vm+yVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mE3NCOP+;
	arc=none smtp.remote-ip=74.125.225.136
Received: from mail-wm2-f8.google.com (mail-wm2-f8.google.com [74.125.225.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1139C606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1139C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mE3NCOP+
Received: by mail-wm2-f8.google.com with SMTP id 5b1f17b1804b1-4bbaf1ae076so19959845e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289703; x=1796894503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gpoMFlkj6uEKKUTpX3+N5BoQEpNdvRrQNHXknd6Hus=;
        b=mE3NCOP+Fyw5dPIONseCM2C/sa68Huh6PToNR9kBeVVKwj0GvjBUtwS7SbOsXropiG
         ZYeVy0WGEgkJ2bPhqrNlPwUtOsJ2qquvqVnnhvt+QoalYUb0j52dZtxPw+dJk8ABxOmY
         UKwjuv0zHHV5jVdfjE8JXF8akSlh12erWXhG4Tv+aPhZQNZy/f9i5COGVe/9l5TY+z0N
         u7oNRXAGP2S/Af7bCVSIgsUpDbtmq+fGQkIWVs6u5STwXGK51DVZBczv9w18kpyxtXpG
         pIlY2t4dQJP765/zqipV/SXHhUnQg3op/SUpr0ClXNB4rly8KC5F7+CCsl0qeLOCAAPQ
         C3fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289703; x=1796894503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gpoMFlkj6uEKKUTpX3+N5BoQEpNdvRrQNHXknd6Hus=;
        b=i/c3ayXQNkJw+BeTXgBd/AXGPt7k4WGQYa8laGm/2SudzXZxXlIU8r7+cxSv6BicwT
         NF/J0N29Y/pPqDc6bRwZ44rGpoeCZCOFxkpo+BrwMNRKkcKc4ZL7oV2Ia33CftwdtKXe
         J9JscEZNEqP2pHF54R8dnLR44+oFLCgehVlK5s2Tccdvn+CSGRDZmJZz849cWEs5yM+n
         oEUdaasgarrx+GrgBcMNOYCg3pCD+1OfQ3qctaipmZGU3wT8puYlEg6or9uslMJgHmFP
         lCDAQ5Jxv/wmxwxmJMk0Ev5bh/btHPjwg3Il+02purSr6HKPG5JSvWTVhHjTthTRRaTG
         fMRA==
X-Forwarded-Encrypted: i=1; AL+hErHzuCp5jbihGkjc0utcRVl7vLpBc1i9H8E+/rvG4JdyaXIw3U1RmYn00Q6wdCjHxU/6FCcilARKDOW5qaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bMa3LZ+OwWJVIPLjh6c/N3QV4Ki2T8eHJvNss5tIekajP2WZR
	/k6GoRFz/g7ZCpCCKYDVMcyaW1JazJv3/EvAWcDURVEG6/YhEcFR3q2M
X-Gm-Gg: AZFdTZesqoJzY2cX4YfJZy/K0on+aynS+eZi5uLzpJWoE1gfR21MyjNxwaSMT5ETJBJ
	+rkAwd3wk4jqYEscLOzT3tkguIZ6uqruF3L9oSi7T3/p7Ir7PcQVQ9G0owkDgQb1EfsFGLzO/MX
	CAkf028ZBhmxaXUy0ROcc1jO7jNUOENp4ZOOQ344kYXa9A3/bi44c4HdZazon62mKQQR3Y2OOiB
	h6mn1iAOu6pLSET4GbCKXZu9XESMzKJ0QV5/92Kt0syG1Cs3TAaPWvQwCHoL1BGBW6I2gQ2WdwJ
	zMYT1Z+oKUGkGSAbyOrbpW1PY674UazcHGH7bPiL2On+j3TjytOV0vlBJtY0NNxOH0UJsjzpyvM
	w3XkXZGyq99WrOQP/pblUzsdKelERNFah9HALjI9Tkca0Gkis+OGr5B5dg5kbDC+8QtuWdBLrs8
	slIKJtp7R+YUkNOuAmrL5uN4j8zBXBt0T+VeUDf5d+W4s8utHJy4axv89ELstkKt7XhddLRoLKB
	oq6xBojGPx0i8yooKCFN5Gi1H7QECxiv9Smj5GMT0ecGI3d2Si0wHdQInJWQ2G0zxsCLSBxPLmT
	JeBWpJbeFLukW/OuijLmufXUwcd9ni0=
X-Received: by 2002:a05:600c:a0b:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bb8882432bmr835442275e9.25.1796289703222;
        Thu, 03 Dec 2026 01:21:43 -0800 (PST)
Received: from fedora41 ([2a01:e0a:1058:7c30:e315:b955:cb8b:b86b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm78657105f8f.26.2026.12.03.01.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:21:42 -0800 (PST)
From: Timo Joannin <timo.joannin@gmail.com>
To: oneukum@suse.com
Cc: bjorn@mork.no,
	gpsuarez2512@gmail.com,
	gregkh@linuxfoundation.org,
	hanguidong02@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com,
	timo.joannin@gmail.com
Subject: Re: [PATCH] usb: cdc-wdm: fix double submission of URB
Date: Thu,  3 Dec 2026 10:21:36 +0100
Message-ID: <20261203092136.247497-1-timo.joannin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <73cba3ca-f937-4588-9a00-28d178b4f76f@suse.com>
References: <73cba3ca-f937-4588-9a00-28d178b4f76f@suse.com>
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

Hi Oliver,

Thanks for your reply.

> Are you sure we can divorce testing and setting the bit?
> It seems to me that this leaves the race open the open way
> round.

Yes I believe we can divorce testing and setting the bit
in service_outstanding_interrupt(). I verified and every
path entering service_outstanding_interrupt() holds
the desc->iuspin lock throughout the test_bit(),
desc->resp_count decrement and the set_bit() sequence.
And every other path that sets WDM_RESPONDING (wdm_int_callback()
and wdm_rxwork()) also holds desc->iuspin.

Does that seem valid to you, or did you refer to another path?

Thanks,
Timo Joannin
