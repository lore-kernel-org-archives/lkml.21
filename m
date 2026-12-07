Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660110;
	b=tslSFHy7PsXx/ICLAQjv+3N+2t1+n6iYtfUQpIYQNqKq7+kedSjLnEzkt15jxybdsWg9
	 IafAdzFdK8kPSfzJ1fUuC8jGpysS27IBnC3vFYqcqYNXzMJYY6wWBf2vdAw+1Vv9WZ6WG
	 ZvIGks1Vn2wWV1TXhq6t73EVODlAQVVZMliR7QdN0ZQXD1QiA1lSrpXB73SXpPnzxvpuN
	 eHFjQORMNZJiDgLBbGsBR/2PgZK4nJulvRy8v4evfs+j6PRiy9yMUqVEXWGrQsNNkHIrj
	 cCdFUkTkV49SIqklpRcTuoD1v4HCe4eRtV9SKpl6RCtN3N8KWkiEGUY0kAxk1TQJ+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
	b=vrEsw3l/A4hFz4/6I3CiOKvpKwkUDN6q5GIxn4MsuD2DWOz0goJktqHSViGf4OXhECT7
	 e6oNttUpKRYzmeQjOTeo69YSl9hRwHnnI8OALKdvZRM8OvyOHqy/q1gRJrN1eMzjh11oN
	 udWAJ6oLwO+yqO/+70mLuFFYYaYuSyxmtjlntoP1jhucSmzrz0sUHjs76H4dfkn+TeV7A
	 UY0KzsKrphhTxXb8FRXGwB473q2MneJeyfwfqGAgGwt+K/I2loZ0fcKCSwrTOmRAjy0N1
	 5jJkv83R+b41fyaYVefc/V56NB6QTKGyRUk4xQQSsR8EcOy0gQMv5f21RzZ4NtOZYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BgP3+oP0;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBCC606A33E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBCC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BgP3+oP0
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92123971d1bso33069446d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660109; x=1797264909; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
        b=BgP3+oP0GENjUqjqaTKc+skJI0UCg09bF5KXkKD6f+W2vjLklNYX8uNyVnWGz4gbgm
         aL8b3qMMD36eGqe+ycz8y2YORra/B9nu+cMplJtQdTvaZSFjKpc/3PCrqxRaWOcPlF6v
         5airbn5GjGnaKb/jAd7yyz/vTl2UXWATGWY1iRukwimTXeT0EODyGyi5Ze03vk9KQ2p+
         abbkYhw9zOiqdc6JSSuOI7YBWBJJ6iamhd2DrOaSd0xlFTOLp7KKqeeZEV+zYv5kEJ5N
         Px0clS+TBKOhPuWB0XYsM6TaNGlZ62ZOG8CnKAtuhYINKa5FGp0J+LkYIC5RZez71voy
         mTUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660109; x=1797264909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKTLCgyPVw32WoQn1Ely4IIzoY6BHGBzLDBrAmNxTH8=;
        b=GaQiNirMYwt7bnn1fWR1X3+jQM/iM8DEGWtHGf2Q4+xtopcAnDBzVXGC1gu7H39dCO
         QIJlwZ0SpxKTyIsJyIMLCmnJHxz6yHna3OePtIRMTBkVoFUxd9jbGx8C4FylF0f3LOjD
         FBQ/YWjuBR2yP9Me1o20tHm4LWZ4m4IYzGFunqL/dqiCosoXbAbYFWQJ1i9XFt/2rPTs
         mhAFX0pSFQnGdD5bvkNVUDgpXeq64TIMppERXOxtYS3vQgurZPsYeHKyXzMzJsT29/r9
         ocs4tlXngq4crytAXxdHH0MJgMYA2c44Qih3+hXlkypLCOtdO5hmKvhYTaQ3fXVDBrs+
         BUyQ==
X-Forwarded-Encrypted: i=1; AL+hErFr046nkuD1jI303s/UYurH/RrmyvPwEbPXkblhsV0Lc4BnvAgOXmg/iTWjQkH5s6IRwQpE5hIps16n82A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqsa8RXi1SDFLSRl5NfK2e/cSC9VGl0D+2A9rt/GrylAOaUOF8
	YwX7GRBfQ/ZfM1eqJee/Y8DaBmAL3ExJLtXioOyXBmLK3Aqi0U5rAKX6imHuBRZwOuY=
X-Gm-Gg: AZFdTZdQZOCIkKnhTVfx3i1TeAGTs/mEqfrftEsPI20KlfLoTMa9razV0lsGDl/kZLC
	IUpEtV1aKmzy/aXljpDVKTCUdiCYj0yC8HWr1/UzxPNChsxi9r3PZB4uFtIToqQhuBepcrSW4Vs
	GBbNuIWbIiPL6+zS1NIcar1THXTnoOWxXPJutICExo6uR42uymNptMhLCCGh5yubaC5EYCTO4v2
	wZwlmiSRsQSi2fp2ENyj3Njeajw+qRAOGBdhfrriDHEdI6J0KSramHp30DI3YLukcTm6qKx4JEm
	Drab76nb5oCsrcHMykxPYuW33tE97dX9IAbyAZuYOYG8UL6qr7EQjEFHstQHslZm2HeZ/hmI2uf
	B9Jhu9qZAHhKB51MuoNa5YSsKKPmpeBw+SvVkj6gRQRBeNbIxj2ld8AQWEIpXcq0xL7td46jdTi
	lWIShqm+dXE7bUPJlNXnWd5cCAxkwOaqg+Cu+BAFzhW4YmqjDjRCShs9qi2EdQq6pKnu+oTbAZz
	7sJZUSqETxG2REmnb8gfjwjUaCNoSnnL4TSvHMjdt9rBpUXcwbmpJQUVwNAY3VCIuyiVHPMVNCS
	mOgSK6osHyGIXc7jwP56T4A=
X-Received: by 2002:ad4:5c4d:0:b0:921:de4a:f696 with SMTP id 6a1803df08f44-921e244f227mr169254056d6.10.1796660108438;
        Mon, 07 Dec 2026 08:15:08 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm91707636d6.38.2026.12.07.08.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:15:07 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabMp-00000000M7u-1ILk;
	Mon, 07 Dec 2026 12:15:07 -0400
Date: Mon, 7 Dec 2026 12:15:07 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261207161507.GP1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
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
In-Reply-To: <axbYYhbOjmKKK_Ey@FV6GYCPJ69>

On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> >> From: Jiri Pirko <jiri@nvidia.com>
> 
> [..]
> 
> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
> >  name rather than 'ccel').
> 
> I renamed "ccel" format to "tcg-event-log"

I'm not sure this is fully best, tcg-event-log is a data format

but ccel/acpi/dtrm are who created the log, and userspace does need to
know that, I think.

Maybe tcg-event-logs is a new class and the format is the ccel ?

Jason
