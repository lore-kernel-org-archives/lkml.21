Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838200;
	b=zGWBFIce4IKSJMvDr1CNTXjhKPPN3VZkKWeDh7zQhKo1pZIF6zWM2O6zvYU1zIEnFVSF
	 nOnmwOiYZGtWxjsEXm/hAFsMvK1G3tuQbl99AJbdsqywe/y3dnSk5IUiv6wjnmsP/ZQPf
	 yUtl+GKLGtibmBs/mwnXjAljE/ruEf896P+9cxGSEOqwAOjNTJClujB3oMYGq6PbkcyZD
	 ErdcrIXlg8FmubgrIXvD9sDhPJ5IV9DZ5Mfh9bJs5vfmzoeMWuyDi+RKJ3ETOmz/S1sCo
	 EhTFdlu+nXsy4bTZp8yEM79GLEFF0RHGMeDJmwIIaY9X0MK45MTNRDYecPWqiHEfo2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=AnXhriAXJUpJ5EzMr1zmPlgEHlClFap+kNZmysPEJyc=;
	b=ojeT8l5zfFEDGh1OupuHdgWOiBNje3/+1Cqz3YO0pgiq3GMdmgrmNFkpt8zqTl423Goo
	 uLYJoVwgNbHtBlrshm0EFUrCnpnKhP2jrAdm+P3sZIhq1mYZ+tH37zRVYGeu2IbH6NYiK
	 H3awXiNGiA+AyHfiZ1Om8H0x3SszL8/vHumheB9n0a13w8lp+4cVqFvkNBkCWSiCGyjvI
	 +eg9+xSa2m21U5w2vWs93LeX92VxHem88cRzsxJq2GZxeXAWGDW/SBYABpkbK/vHB7Atb
	 WTyVPmFixH3IdGAM+1Pszt+Wg0nbsRgs4JdCRgpsOZguZWR1fnESbQ/6vXyg9RkPNLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=bnCYT6eF;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9308F606A31A;
	Mon, 21 Dec 2026 07:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9308F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=bnCYT6eF
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jt8zN27Snz5B1Jy;
	Mon, 21 Dec 2026 15:29:52 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797838192;
	bh=AnXhriAXJUpJ5EzMr1zmPlgEHlClFap+kNZmysPEJyc=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=bnCYT6eFGh0SfAB6TWbHCtjykjrxL9qlno0T1n4bFhLs7wK5bPYX8NhRXxt1JIWEI
	 2EHEH/RDyrRKqlJ8ROQGAyLhSxe8jKrxTLrvvB1x7jqVTCNP+A2Q7i87KSPu79KVHW
	 wp0j58M+peJcncybP4syQWiTH3y6VrKZvXCuRdIaS6sPEzWBf0Lh/Qk46bJPUcsS+1
	 ArbLxFQ7Zhra1R6BzGzHBGGKiNkkmr41F5oa9Mxs7HYll6q01P0Xrota7zIw028V+5
	 Ux7TDc08JDyIkFhw5BYmTmeo86t/V3+aV0ZRnCVVqHvJo+F01lW1GuDHzhdA4761Wg
	 bSPd24vr2pJJA==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BL7Tjh9087795;
	Mon, 21 Dec 2026 15:29:46 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 21 Dec 2026 15:29:48 +0800 (CST)
X-Zmail-TransId: 2af96b28d56cf22-62029
X-Mailer: Zmail v1.0
Message-ID: <20261221152948037OSngdU2JzhOueMoeZFufm@zte.com.cn>
In-Reply-To: <CADR0QSKOZEKXGyd0VWOctEB3C4odEMuZH1HVRp3pT630hB6HDQ@mail.gmail.com>
References: 20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn,CADR0QSKOZEKXGyd0VWOctEB3C4odEMuZH1HVRp3pT630hB6HDQ@mail.gmail.com
Date: Mon, 21 Dec 2026 15:29:48 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sarthakkukreti@google.com>
Cc: <dm-devel@lists.linux.dev>, <agk@redhat.com>, <snitzer@kernel.org>,
        <mpatocka@redhat.com>, <bmarzins@redhat.com>, <ebiggers@kernel.org>,
        <bgeffon@google.com>, <stevensd@chromium.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2Ml0gZG0tdmVyaXR5OiBkb2N1bWVudCB0aGUgc2NvcGUgb2YgbWF4X2FjdGl2ZQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BL7Tjh9087795
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Mon, 21 Dec 2026 15:29:52 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B28D570.000/4jt8zN27Snz5B1Jy

Hi Sarthak,

> Thanks for the documentation fix. Slight correction here: verification
> also falls back to verify_wq when it cannot complete without sleeping
> (e.g., error handling/FEC), not only on a hash cache miss.

Agreed. I'll update the option description to say that verification
falls back to the target's workqueue when it cannot complete in that
context, such as on a hash cache miss or when error handling (including
FEC) is needed.

> I agree with Eric: the workqueue tuning specifics should already be
> covered in the workqueue documentation and internal workqueue
> naming/lookup details should not be in the verity documentation
> either. Adding it here just adds more scope for drift if/when
> dm-verity's workqueue usage or WQ_SYSFS tunables change. The same is
> true for dm-verity using dm-bufio and dm-crypt also using WQ_SYSFS.
> Please drop this section and keep just the try_verify_in_tasklet
> update.

Agreed. I'll drop the Workqueue tuning section and send v3 with only
the try_verify_in_tasklet update.

Thanks,
Shao
