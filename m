Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025742;
	b=T8oYcZyVJPbEHbRoU4K5xr4luGsIRx7PMRCMhhIveS4cuMQaFQHwznnOzn1GyXbJEif2
	 Rybqk8zS+eu/T3PAqTIW6Z4PwgB5Z+ISf/wrg5qRhdZMpWRU5UGRFcnzTmZ6oGdYLDdHr
	 z4cjQdir+8xtPz3JwRePDJqKTsMc4tt/Hu79c4glhZzb4B4cU3PqJ6InNEfIatvS0Lb9/
	 wYXETvNvQ+0hzdtYkozTWP8a7okmdtSAGWq6yCsTFY1jrKdTnZf7T7/36zK6nquGogUkk
	 ZmLogG4ZOC+Q3pgkpit/ueaZw9mjJIUyGbNPt6gk1iWuL5TW7XU3cGOl7jWKGE47DqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
	b=J8GZrZ8RoLehDBEIC71RFk3otjbYIeTiL9YO29fIKzo8GANybXquZLTI3NBw2xiGHfXH
	 EYIijgUvW/D0VzVmiIK43bunDUVLT0DOzw1Ul2yeUeWnFKh2Gva7FjFDrix0vBng5ca4Z
	 E8Nepftvtf1wX4rSt7tC9yqfyLnzrmWyIkLOog7ZUmookbYMMwr3r0tI6B5NIfPleyM4z
	 t/GIT4FgcMwi50lVPwDgj1LEHp6sHo5XbikzGfKFry2XhCU8tCcADrwCKzM3sXNO2y7NT
	 cl8bNsCy5idoeBkX7BBd78BQ2RHdVTLTfPQZutIdrdoMN4gWwFsV1j05J+/7+X1VRzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n27qIThE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D97606A681
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D97606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n27qIThE
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso7722e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:02:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025740; cv=none;
        d=google.com; s=arc-20260327;
        b=IVBT041H7xXbihDx6U54CjgcSJDoNsIUN56E8TE4/8ENTCFZVwBike4ObB9rfGW6tw
         4gkk1ZtrF5J320dFZpPGitnIH5OwxRZF+B1aUTQEAeI026trIYeOCdhpEoGutSfsTasR
         PkFg0HRwAnzcPUeof+zk7Dlh+anzrRREdLE4lCHpazU0T52E2XULGLcdM0jOtlYDLOP8
         Q8xyl8WuJK/I2rBoCkL5PnU6NEleh73grC1ShhWUxGbpxShAAusFssEdKjr1yBz7AuWu
         nKGbWbVCxk4dzVgl/Q0bYSlbaFzH0aH/hwCqv3gzqlTaSGWE7IL+yEx/oBPUOxFF6cEk
         77Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        fh=U7r588ViStiC61bD1L8vXw43ciKIiXZlZAAuigIexiQ=;
        b=ITGAzS3TIFPLFt9wE5yoTYY+zQiNROL5tj3fPSCNqNKGtNwy3J8DMBs5Rz7D4X8yZH
         GGzRyBaIoykWRC6WTU53S7/9DZ6JpcNCtwwSeuiEepG7OFnGv9Na0GLh8/CfGoDULvwW
         kRM8KvG4MAcqrSrlRkYkXkNJKFpGg2Yn+CNB0oKz0YiTTwF/60VQAP4StwqSgQ3BHthg
         XLzcazRDBxKCiP45puFu/V3ySGUZ7UJ4nlhm+PYKMetjckKMgxtoQVbWD/OmuH9Q7Uxe
         B6yGSXCBQ0z4gqdDERDgTQCBzQy619k11L7X6RtGuP6KcCGubvR4TgiVKfNEKB30Wzle
         D1OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796025740; x=1796630540; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        b=n27qIThEeG7W1R0qOCjbCe/aBI7yfxGX2iRMlblqeIBejW+uwyyqwV5ENtXpNkpXdb
         DcjjF4RwWmqicKeUxNPfCpxiBI/8YrDdnyBdiZUH2jpwtIxcGhDRNkx0nbCNR4sMXskP
         LQCK1y369BMNvr0EsYHZQGbHXYv/6YHwla81ml/Vh6R8GOqxd0IqoBXjLqOwLfdZsv6l
         jNIyM34bFKBHG+0/F6VM2QBpRnOGo4WCWQmSuRYH11uslgx4iBuWdY1VKQd9uUu/Fz2S
         b5OJCDaSi63aoV+TddRoB68TMlSyBVp4hUQJfGvmjr+8pcUy44xqOwl1QViML7yGAAfX
         WO7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025740; x=1796630540;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        b=zksvOLjwFssBu+b7o85pEi/JpK7CMYockPR6WJwr9gdledQEJUp+AJxV1lfKy2Bjao
         /YRu+FOnhydqS5mawBT0TKYbeEGCF9z+Dv/tXzekJX4Nn08Fg4eCsKfZnbWU69zdmODo
         zegEseSOf9EymRXqNIxmaP+YVS5ExuWZ/7ehTIYP9t8/SXZ4KJVKzGkcZMsRud/L2c/I
         5QzrKSksqSmws7Y4aSiQyr/dp83GMovZMdp9ECmMS2IguzXC1h91mB1Q9m8keLEArKHD
         b/1+UKGW4mPzaJdxyWwBswPGaxAZvvyyz07ggO4NpXpiv/Cyfz9grQ3mRgcXBtb2dXEc
         vbnA==
X-Forwarded-Encrypted: i=1; AL+hErEQgRXxPOTIap0zonqNPDP1bmk41zy3Wti3vPOVae5aXDnWOFMbBH1lqGnvyIcoyJigIZeuzb1Wm2qydKw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aa3YdixDTVkDldCz0fmcBNhr6nyh7fHMJXuErtCYNEB16OZHT
	JbZXcDUO4P1tYF03V3LmEuATbEO/lHPJQuzeddOCSzr5HR+cPEilfldFScvEQvbtGFf9HRj9Dne
	WwfGfMBgN6oTsfyb0ralaB4rZOP7g/8Hm3v4HEkDq
X-Gm-Gg: AZFdTZdCyRDRwes7iOfNbz/mkbGW9OPi0CWc0Y8Y43Yz4qhLt+ytBv75cCTNy1WK/kD
	aTxYTWZ0mAPWa0s6d9FhPavH6qx6GSP/asYhFhflM4oLV8N1z0kon3vlzim0ox14Kv+xKsCupyM
	pCzeZZg6pzz5ebLvKbcjERmCVADnxYuHTWtJf/lpOIxh/LpeEKgL8EvILbuFO6K2mxwAibZqqVj
	i+rtz0ccaIzb39FdOx4lVNjMfSP/QrD5NJRbvncNt7Ye0WcFo9Ms/MHAYikemSzH4WMs808BDPy
	TTXhrZaNsPLwgL1sNLbahH0UDZju8uM8/gTbn4WfXOz9IzWO47t/JOfAAz7nM8ZVBTxkRyakCJF
	BYmjgWWRDyObhIb7mOkXv2XvI8IGrHIvbeKc++NAHFVPFdJgwJ2FxgVkNf3W6FE5SqVNjZqEP3S
	a9/HWLAMdnCtNgJdpjf5bslea3kNVdXn5/9ZpWwcch7SfZcFY=
X-Received: by 2002:a05:6512:1250:b0:5c1:4cd1:131e with SMTP id
 2adb3069b0e04-5c21a261fbamr990505e87.11.1796025738504; Mon, 30 Nov 2026
 00:02:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-3-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-3-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 08:01:42 +0000
X-Gm-Features: Aa3M54p6RROCOeZwhFYjmbz84v47I-Ua8_3-ZFyMvRi_divT3TUxV6AhRjLMNsE
Message-ID: <CA+EHjTyUYSbzXu2bZKyWxgkrLwh+Pq+wL0MVgQvoSPcHSTRLFQ@mail.gmail.com>
Subject: Re: [PATCH v4 02/11] KVM: arm64: CCA: Introduce Realms
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Suzuki,

On Mon, 23 Nov 2026 10:42:22 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> Introduce the Realm VM flavor and per-VM state tracking. Realm and
> protected pKVM states are mutually exclusive, so share their storage
> in kvm_arch. Adjust the protected VM helpers for the new flavor.

nit: this patch no longer changes the helpers, only their pKVM callers
in arm.c, etc...

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
