Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711626;
	b=eY93K2/5oX4qgggch8SwQjXxndiX+cxMf/WboX4hT4Rb4Vmx/UwhBQTWPSyuCtkTn1Bv
	 8e2ztCrAfl9lj9Ve49fEm7ZVhqVEhztsLJqTQwmNIkGtbMWu2VxuBSuvljongKG8VdsAf
	 hdQsIVcLK9g1f3DSiNQLNv6t1lRZROFD0lN+zG4ukrq0+E6zqaWVGjNqYdknsstvTFXMR
	 kmJaDrCXEsv46b6ucC8zcmWyJ0Mw115dfg6nFHu8xx7QUYT1vzIPuwM49P0ebm2Emkq/x
	 IHdTWePAPo9ZwzKw2x7hlT9MUVtadKndJEKzD19cN4oR/W7LMZ7pvU/GmErwFSmSCJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711626;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=17Em4Vka8wXcWakFY9QaRnQIsm76cD+B5WxoZNwZJ/0=;
	b=MX0GEzz0xyzJLKzMiHqN3tVbOgBPQhsCvq6JE22IXL5lDRrbk5Dyn0XYdNk89fG7SnIT
	 tlYaHra0cm0U/dMlpbA+llZQ5J7EnZmix41aCciC9DckKhc/c2dl1YdDZdxseOKRaNMWd
	 ycB1GrqvHW0fqVaid34Z7GoVVuoNitTsZK3VItc6H+2Hfgl6BUjDf107uov9IOrs8ztFm
	 aJYX9uDxjaLg8I8MuEFJc9BJ+5HEYX0HLY4WfvkGleR0KXWw0qLRZ5k0yrhriZweolcTK
	 J8ldFxXQSy7ii9cw8BHMg9KpnBELAmiSPgdhKskvuQrMMMcVUmgVWZPcVt7RO21kdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="DOTT6F/f";
	arc=none smtp.remote-ip=62.149.158.117
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2276606A687
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2276606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DOTT6F/f
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id jD3exn1vcW4WdjD3hxEThI; Thu, 31 Dec 2026 11:06:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798711617; bh=tGFE98t8uL1vj9HUTQ4aQLYZIRgsNiMeRWkfh6daXMc=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=DOTT6F/fKFW9yMGjcR9BoS+BWJGEpGohAcREu2Y7aPy6VhuQWWiP9ialDqWZSOWq3
	 8R70D63T4ORiUl0upHc+Wg4ZIMFsE+dkTrkE5KgFG9Q5pZl759sg/GBDTul4ES7sQA
	 7/AKSsrLCCl9438R+I1qGvdAzkO/W1bGBSKFReDVYWAfkb+NmOKf7c1fsRPUm+AiDY
	 lpUy4jMvea30e6kB4kyMRYd1uHYq0W64GKqR/VprAlOMKTqNuzFLV7VWRMND4tkpxe
	 /KZoSlSjwwwlOVV0zyLoQ1S7RmQDe6vgVoPeUGYxK/d2LgY9orK1QDGF/NSEB80Dom
	 y2kKaeCro7t7A==
Message-ID: <f4c3691f-d7c2-42a0-854a-f336a553fc54@enneenne.com>
Date: Thu, 31 Dec 2026 11:06:57 +0100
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
Subject: Re: [PATCH v2 6/7] pps: generators: stop TIO driver from writing
 pps_gen->enabled
Content-Language: en-US
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
 <20261231153637.3736847-7-khai.wen.tan@linux.intel.com>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <20261231153637.3736847-7-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfJ2h9KMzYxl7gH7fgr+cx8P42T0mM6BWJ8vq0kinP8IudGCMWJUJ5RN1/tpnzAVGmOShmfaM+YVmJYxTTYazC45VGZ2u7smUNReFC1xuZ6djRR1nlqK0
 tizEKDKtKkE6K7PniEuvzJq9tZAgHUWxks9PI6PBH5sW+7FJChECQERMENvclLXHR8+oNeoS49F3hja9L7DHPPSRBNi7ss5PCrRvKPHK1aAH6tNLWGIs029X
 FH0rLSbki2mpvlrCJv+GXgZRFZdymfwpif7wQHsZ2en8UA3YNnr8wdbhVE0yZ2icIlmgA7DBT70riUT8qPss/z2RJDmtQFE0ZwFx+ZCz31BpGWsRisZ8oVfE
 NV9Tgi+UiZurnC62jQkrVKkqcxdyA7vC0qFSPW1FFT0/yo13aIc1BQEoDrfmu0RPTLCDxNOlA012UrH1B2H7hKN+keKgNCgqJbrSY4ebn8Iy+rZ8lLCFBvjf
 MfaipQ1I2QpgoLUDUwwqQruHKUvhH8tSAZtzFz51jgrCYRTLl0BGQeplg50f0qhpX3ACcoGkliBn5roAnu3YA+9QsT5h1TnPmqT5tQ==

On 31/12/2026 16:36, KhaiWenTan wrote:
> Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>

My Acked-by on v1 5/5 still holds, please add it in v3:

Acked-by: Rodolfo Giometti <giometti@enneenne.com>

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
