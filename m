Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056121;
	b=4A83rkAoGazAYY03fjoBtFw+lW7i/XAhJk5bkWZRlRm3GnXom0hLdIDJ617kNX5jsMY/
	 P4LPSgpYSINAYzWOnlli/WBHQFlawWwDytS2xVG1J+n9ee/ZYeiqd4yL5cChXncH82i1U
	 1ABlLPIBkPrjbXmSzQTQElXxFYnVXYin3rNelomnIsLdig/hpTXp1ENY94xtLsTy59BZi
	 BdvTFjd2e8yhwV4Un53i5eNEiQxBYrBxsy+feTL2nSlx2nJesXLzC+OUFtzOpvvHxVqfc
	 T9B/5b2RjK3Btk4wg/1Uh5ZiCUwXSecVNp2BJmcz/mjKRyIt9NPh2LEAe52zIkYPCAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=UIs9DyDyn5kbK7cSiuM2zYW5XQ/0kE3+qb7M123IK3s=;
	b=JDlbEvCoKhH6De2KKEfi/GneJv99Q6e7w+XThb8gHesA84zCTyTTIYY6lkIUA0TCFk8d
	 r/at95TpY4UEwNZYOIwGsl6L+flTQFEqNv2sMtnbxgI238Gktou3ysWeTEr/CzUYqXEeF
	 UwDy3n62MTtiM8bmr8hNKdHXPAoAxbJJN8JZo18Or2Hib3j8UeK3KVJr4eUX2kda9agc9
	 GpSKIdCKSVn16MmqwDTf2c3/bfZmv6p4V56Awekx0lFGNxKwgQvc+RUBjTJwH1F6h+SlK
	 IYudCh5IraNSmjiQ5iOqeKqIv/UMJ4mRJnyrk1DFW6x90bIbnII/YLqpDgACpzCNZkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TXCOhiRx;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BC1606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TXCOhiRx
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so14091345e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798056120; x=1798660920; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UIs9DyDyn5kbK7cSiuM2zYW5XQ/0kE3+qb7M123IK3s=;
        b=TXCOhiRxDXK4iMYTlJiD+XsmQ+gIqWIo6/s+PIx6xx0MgE6BUM+Xn1t5BzItnxbS45
         rWcg3p3AMvDs05edOMygggDykIdTCwROOpmgUk8PYpoOv99cwR14x6FLDII3K7CIv6xt
         fO54Hu1Af0tDKYeq+BfG9zFqs7bYkqYwTU/J8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056120; x=1798660920;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIs9DyDyn5kbK7cSiuM2zYW5XQ/0kE3+qb7M123IK3s=;
        b=ueyNxt5kw00aW6DTPZ6eM82MIeMlmJpvph3l+wck/xsA7zPX5C4JpmZ4Bts5wsgTJq
         rbFSiUnQsTleRMqORydovYycN1ufFrjk6kuhf2ek5BDF11rl/U8PjAEryDvxr2kTH8LO
         KU5n0KOJVxoj/fV6KIv2HYTuqTLQENDKivGjwyo31B9JGq8JLIVJajlRFljrOHuAw7mw
         2I7tTZFD464qAc97mXO9rJE8ICrz5pOAYjOKuLZ3/dB78zZoLWzP5B7eW7KsQtNTooUa
         2CLNnx8Buk2imIAPPIGilmbYDuxrChAjUa5VPnGI0+EXagNmTO/yQIqlcPKUoHKekJsI
         KHSA==
X-Forwarded-Encrypted: i=1; AL+hErHjZirocyOr0Zc8AiYZOoXIN4zGeojMvHH7da7qV1RWMhNWL3zZjkVaxBeZCjqlUmPaZk7xhXXHTJ4cJVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcg/jpgLEtyQ8sTGK9an/y4qcAAoDL48ZsMWTohAPIyfvWR/SJ
	31ZB0eln0MQ0jdpF4jeHSsPsXOPimHkWFOxhZzFwB9WkZhcyvNk00gKj4RA4eLDzAuHzHkpOZnC
	h/ZMm4Jk=
X-Gm-Gg: AZFdTZc13ROKJqoo+Bryj0KzhZ+GO/pv3NiiWXvLabz+WQsVhaWKReoP0iXiw3ajO5x
	YkyXkHBfUxDWEu2lEOH8thBdVpzGruKzy5+9zGxtcg4TedaDUUw/+MeZTayOMOmPk1M9gD+wxb1
	3L8FOQYewhlAC0kORaYicLfI5X8o/K8AmPCBgj7SyMUNsSx8lM5w2SHDlBuyC+sQ2BPbmAIARzl
	ESRc0u+p7JcBhBlyjKMNhRvk+cpR+s/OeqrOkFk/FsRCnK8uB/TOpQwJ7GvYVCsIr0lcRCe4hMC
	YzHoatQ1qQEYY9Dr9i9I8QhEuMx5qROIOTkCMrYQ//hwQFfLQCFGv5NBwOM2TshOKU3UctBuHRE
	8CzhvuAVV3rXFIRrjLJ8IBAm6Uo4/buo51txtzseIsCKLp4eMK19FPJf/Idtk1c1hWv+Ft5i34z
	WSAUsuRqng21odZswvG9GhVDUCTs428fg6UY6BxUzAvdmnwVTciLlJeKtghnf7EBFgO/lwC2rBT
	IXly+sSMXgtMeEADRUhgjd7tOs+HKLXvxetI0GClLvSD6Wt49HnL+UTPoSvA7CsLx3GLmGxJE5w
	y7lfoveuD8NL+MjpuVf2ayjAebwYk2WzxyMTQUlNZBikxbqrjW33ySIi/bfr/Cz4bKccqxUtsVq
	/iD+oTxHi6GSyKT3VgQCDcBSze/3iXVQvtBxHE9AeszwtyI0YVvhQUCL405OCXFyeLTje4f+q7q
	mwlWEbc/fGsupy0rq8O7xbKZ/+t0Xgy2oNWt1DRSMMPb7a9EuPjj8AxLvd3o/BXhBAagWbkmFyl
	59X/Qo8
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr133617325e9.8.1798056119799;
        Wed, 23 Dec 2026 12:01:59 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcf88c139sm147200525e9.9.2026.12.23.12.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:01:59 -0800 (PST)
Date: Wed, 23 Dec 2026 20:01:57 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, pratyush@kernel.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
Message-ID: <aywotRgp1Y9B2Q00@chrisdown.name>
References: <20261223153030.2289743-1-tatashin@kernel.org>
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
In-Reply-To: <20261223153030.2289743-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Thanks, this looks good. I reproduced the KCSAN reports against lseek() in
both memfd_luo_preserve() and memfd_luo_freeze(), and have verified that
they go away with this patch.

As such:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
