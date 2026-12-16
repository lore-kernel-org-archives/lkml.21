Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440859;
	b=xpdj1r1+HkYNx0KUoSeFFv1vVNS3cxFwltH1Q+k0th0pkH0/Y6qRimBmcKyuAiafTLCU
	 vdHxGkJEClsqOZv4vtmhsZX+vBEpUPEks7OGpk+ziNa2ORYym80SVrclg3UrMTmLjVZpF
	 J+mmb05vZqm//LSLIoqfFXvOcWV3Y0GtsHalElX2E9X9k7oYX3aNmuTa3M2OKPjAI8h60
	 9U9FXApddA25+dOd4bWROasEnB3VJC3D16TVtkRva5/V3eTFJOtlCJ6L8Qri9JS0t8WTW
	 KZf03z9iS0dckqm1uvsKDzZItMHSjKVZM0KqXlVmmwN9ZyVw29XoDeNAu7/acRaXw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
	b=QJl++GMl66LuIdl09jFLr/pFeWEnwF+yN5nqdeU17niESVFf/56zzEfCo+l58Lgtch/T
	 Pd5lriNe7XqeVFuM5Eru1niYKOf9F8AgMx7qGAbWCWS7+9BcvCjRB0r4KhvMtozVguITg
	 N1mJiyrhEeXMUmtvJuA0cFETLJbzHS6oOY/bLje4mssCv3rMKxuTRCpPN/YEWb4MZLvya
	 +7H0vv6tDgzFEce9H2W3k6AD4xoRvwH9far8G6MdRX1WfhTP133TfysyOSvhY5k3t5xYg
	 igZpHyiqby2+UmvxUm/UmaZpf+VRMZ6qjSMyv4gS8wAZFQwz7FHobVRugST+Zzbvjhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOKIxuil;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF0A606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF0A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOKIxuil
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3395822eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440858; x=1798045658; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
        b=MOKIxuil7PHS3RKuYj65xXyUr8evcJc+DW9C0innqtgUIOoBWzDNS4wFJn74AGJlNF
         orrNgDtU+GI3BOFkzYIjQW2HuCHbFmBlQc/CqF1C2zR7MlCJvGiidu1er5E6OBfomBYY
         ATDJm9DgekZnVc/QgiqC1g1DElzCdu0fAqs1lH26IaQoVUlqEpKzSemUt7S2s3SLblkb
         /uEFmqZJ4vl9wvkG2fd2zS9YN8r8SZd7sgTNF2WYIwJmBoQ1NNPxKiE3jfWLCCr3dQZW
         XgdY8kXbrK26pWdQjQ6rbmSJqYt/MG+8O2XZkXOy4gtCxsdFXl8xvjwH/wloKCS3qzv+
         TYBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440858; x=1798045658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
        b=baTOKxVaQLc2KYJTjzfZLTA2jrZf7iBc7eRSK9wWixjsmygClLgBS2+4hBw47W3x0I
         9f+Ek1xDxiygVdEwqMOWkv0oZoLKEmXGoxwEMsILiQ9C6581tMJ7CiNnITgn2wW+8kJn
         V2/zwk+ac0O9mism6EBV60XNBStJVojobLT4N9a+B1ITSy+kj/6F3U6ABhWhIRl15hn5
         +3imurRZbIfhuoxJgP2KlgRudLKt0w1OyMYJbKkEmorPuP+BOn8aBzHxUfZeaVG/is4N
         zEIrlaoxJrzYTSTUGjiYAS9q22biF6Mo7cOlPJT8iqx3is+7uYdc8BcutJ1ATU8EqiM7
         X/ag==
X-Forwarded-Encrypted: i=1; AL+hErEYq4BNk/nRUO+LK0VqmnuKJPTLtyJcN2ppevH0TZXUbbbOFQbs2AqKrZIGknjtB+G6Mcrg304FUk/20rY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4CSetltLkSBNF6UeMZRRIzAuNo01geyoGdyd5t/eryt4BeM3X
	vrfsyxGHoYSmdHaHePvk2K3GP+7FSi6sBTWIzX5lIXNPhLKUw0lSzqSr
X-Gm-Gg: AZFdTZeNEshLUe2GhyYUTEgSObr0vgq8gv82rWiaXsOTJvruQl/CGlkVPpyVKYEqUtv
	gmd4J/pVwC6WUGTI26CvsvBuAKzACTgmL+K6af1csO+T0iXpswKjhtogNr2hMzuLT0jR/SNes7H
	lOBpi3jG1ZCEY9cc0T+jqIqxhFm9egC/Ckebn5rPIyiyYOOnKVx92DrNDdew79ijUMcaqu81yRP
	5yEwLZWFgvGUBtqwPTDMqgNGo+NEUq3YOhhq4H7trckkYZdBoogTiNKJQoEhNHfWSojLff1E1Av
	nO89BOTl9Iw7JFPtHnmXsAizVFoDMV+GhvIgQ5h88aDoN3Z6FTsqCquFuP95N3AfZ6ey94Dg4BA
	YBf5QuwvozYTHUtu1Eb7K4pVeYDjQ48JD7lmq3gpxYfO4VW6lMDC/ho0MtUeQDeLmY+MD/MzmLj
	xsMw95nkZP6s7feOW1JoGEzJ2aFWu4Y3XXcdm4Bpn9ZMMoMYEZDDNGWLuA9KzhR6PnbAVC76zxv
	EuAsaAuia3+1yyAsHpkSsv81geT1lPT06XmnxB8ByNEFcmLKhlFkradgUpmdaEoxbRLM5dYNwHH
	ucum9PG5Z5o8i4sVFgN1ayciGaz3J/wP7fQntEiEn5S7jq0=
X-Received: by 2002:a05:7300:4350:b0:387:465a:8e77 with SMTP id 5a478bee46e88-38a542d72b3mr4312811eec.16.1797440858389;
        Wed, 16 Dec 2026 09:07:38 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14235554eec.10.2026.12.16.09.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:07:37 -0800 (PST)
Date: Thu, 17 Dec 2026 01:07:19 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
Message-ID: <47hrezcwfcucnqbpn5vkvqmqt4tuyqodrpiiwyxjmelv7qrmje@bmzw6uq3fr44>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
 <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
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
In-Reply-To: <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:59:09PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +		thermal: thermal@d4018000 {
> > +			compatible = "spacemit,k3-tsensor";
> > +			reg = <0x0 0xd4018000 0x0 0x100>;
> > +			interrupt-parent = <&saplic>;
> > +			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
> > +			clocks = <&syscon_apbc CLK_APBC_TSEN>,
> > +				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> > +			clock-names = "core", "bus";
> 
> Cosmetic: the binding lists "interrupts" after the clocks, whereas the
> dtsi places it before them. Aligning the property order would make
> review easier.

Thanks for spotting this. I've moved "interrupts" before "clocks"
in the binding, including the required list and the example, to
match k3.dtsi.

Best regards,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
