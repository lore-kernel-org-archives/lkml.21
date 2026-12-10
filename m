Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888464;
	b=snGtRO7gttUACX+r0hSvNrx9+hIVZmuQsgZNTjDr9sNoCihFwhcLQnWrIFv3jb/Ct9zX
	 mLmkDlg26/WWU79zcTQ6HEcxGdtS842WxoAtkw6AQdIQA/kjB9+eeEn1Wk2HVt9c73XnV
	 UXpZI+aiPs9jACf2FEbGWcqbTCoPvkZRkQn9FxyUJ4xaRIQH3dvOMkocJx4JTPU8JF2dc
	 Bs0T/bxOq+6g8DCVP1BRg76Rn7VGwgEa3nj7GSQkfcbowgwZFpT/6j6cOH5XAPvqAkNJA
	 hnXnEhOWAYa2BTAdCm/sLDY0Q/dmB+MCDPeumln2FuSM/CeOlLGc1BsMoWajdRpfk5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888464;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Language:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=7npRElHN6G6+9hNibUt6ZEBvJRr1510f1VJW8bTeEj0=;
	b=uxbZzV/rkif4WPgtN0gGDXKEzaFYVWvd/KnxJo8wfayowm94G0s1PKlpiaEddFJu2OW6
	 mZciOXVjKTotKTLskTIBL2/POjWOu2Uvy2+pVRTvqey//K0BJBZzTvflnNsSGWeYgY3vR
	 ehZVJQOv2FBc82X3A03OBGROT70MfuYzaeAOizBMpyOniyJKLyv+YIpzj0Ofq6hyjOzQ7
	 s7y3Jto+rdQql2FwXzKhmm/7N1BO/13OnzmV7c60Ds02MESzmbB2rfx/33tDyl7jigXYW
	 9WIlTawjrht7u66MlWwdp2DbCmywcocFo2a95G/AyCi3Zc5FW9qcQJbX4c+vSnF8EZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sWRCS2Aw;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A00C606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A00C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sWRCS2Aw
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=7npRElHN6G6+9hNibUt6ZEBvJRr1510f1VJW8bTeEj0=;
	b=sWRCS2AwCYeaFr1vmjprulc0TDj5M2k7yoJ0+UOiNUGGTg7kO59UZvddOqDPgbKcEvmmg0uw1
	FxRs++S6kYtZrmC2v5a8DMkbwfAus0uzOBN/JhGkEt/9XDmb64pZ+4wErEIL0T4UAkz2I2dO7Gw
	vjUcWM4+ki2ZsS0cal9ZvUg=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jlPjZ3XqGz1prLn;
	Thu, 10 Dec 2026 15:39:30 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id 3CF4240579;
	Thu, 10 Dec 2026 15:40:59 +0800 (CST)
Received: from [10.174.178.219] (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 15:40:57 +0800
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID cap
 with a build-time check
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
CC: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <maz@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com> <axk42VnJmO_C7KY4@red-moon>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <7a9e2b7a-9539-29be-7d51-41f0431b613f@huawei.com>
Date: Thu, 10 Dec 2026 15:40:56 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axk42VnJmO_C7KY4@red-moon>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemo200006.china.huawei.com (7.152.185.252)

Hi Lorenzo,

On 2026/12/9 19:17, Lorenzo Pieralisi wrote:
> On Tue, Dec 08, 2026 at 09:09:04PM +0800, Zenghui Yu wrote:
> > @@ -15,11 +14,22 @@
> >  #include <linux/irqchip/arm-gic-v5.h>
> >  
> >  /*
> > - * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> > - * table. Systems supporting only a 1-level IST table aren't expected
> > - * to require more than 2^12 LPIs. Tweak as required.
> > + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
> > + * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
> > + * LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such systems, which
> > + * aren't expected to require more than 2^12 LPIs. MIN_LPI_ID_BITS is at most 14
> 
> You should not mentioned 2^12 because you are making the check generic on the
> macro value right ?
> 
> > + * as per the architecture, so currently the table is at most 256KB (with
> 
> Remove "currently" and I think you should also remove "at most 256KB" because
> that depends on the static defined value.
> 
> The current values belong to the commit log, the comment is there to stay
> and should be clear independently.
> 
> Make it generic and explain the reasoning behind it, that's it.
> 
> > + * 16-byte ISTEs).
> > + *
> > + * On hardware with 2-level IST support, it uses a linear table only when the
> 
> s/it uses/the driver opts into/
> 
> > + * whole ID space fits in one L2 table. The table is then at most 64KB.
> 
> "which is smaller than the size required in the linear table worst case scenario
> outline above".

Do you suggest something like:

/*
 * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
 * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
 * LPI_ID_BITS_LINEAR is the default LPI_ID_BITS for such systems, which aren't
 * expected to require too many LPIs. MIN_LPI_ID_BITS is at most 14 as per the
 * architecture.
 *
 * On hardware with 2-level IST support, the driver opts into a linear table
 * only when the whole ID space fits in one L2 table. The table is then at most
 * 64KB, which is smaller than the size required in the linear table worst case
 * scenario outlined above.
 */

Thanks,
Zenghui
