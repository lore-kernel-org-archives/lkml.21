Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662859;
	b=yN1JWh8JQVLCj1i3aFA8qTY8uBpRRjU5OcDJHG6kIOeFfoLEi6Lef9CskgWXPuI2hUjT
	 ERU9dSmvy46ZgqDof0QlN4mfHOrlnlRtR1WUXr6ZHiKvEtaQvGExhXpLjFqUyF5C9pn/S
	 1IS6BM1DLvepBfimG7mtNf5Rb8DVjRnZeSeHaNuMgeMyBjT22mieW4E0dchk7bjhGFxxf
	 IQ/40PztNktugds/Ku/LVsfOi2iov9+dHcMOow297XoallJ3i1WgM0xDCppSyc902/KLL
	 D46dTlkHFvbrEZ2GHDR51UJ6i8qI0Hf5R6PwKRaruqocUfvmzv0zAe5ZgpgqUPjX2tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662859;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PRZAD0UVsc90MKOvBdTZ0pUDuJTaYbaOi5nKkXv5XaM=;
	b=hAaI/T2DUfY0LO/ioV5colQnIY50KpisLCE9vZoQqlPYTiNJx/3iNXZQ3v3GNsdJA76K
	 sv8VGYiePHBbLt84oGPSFpEzCdIF2SxEkkf5lyppBIdl64QCizXA/uHOIFjmV5Pg7fsMD
	 2dnnCMH42/s6C9UlecAXpf/3XLr7RQZSBGRiiYKazJX2/lnQodxBxr5V3tsRWmzwIclAC
	 FGXVkhemw/MS3v2mCo0nSmhsxPuAyhB0I8HZagWrLPd3c2IUsgcL19WJ3DvKBXi2LPwGv
	 JU0ntKDuZoXUMekg0XKVyQGGsK+87VKfFD6o7JC5Q3+Fo5QlE9swWPPJdc7U+8yJXFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ymmnIZIy;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95B64606A32D;
	Sat, 19 Dec 2026 06:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ymmnIZIy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ymmnIZIyjhiln98k0TYB74acVB8s2NiLtgjEIedL1B79A2L7i5j0u2edvYFv1wawh+WJpXhcbD0Ep
	 9YndkB5pFlihI39kHSVSO6bqOnvAjWv7jl3hH0whKQyshWYXy8+7SV35e8uBScDdic6UzrKdFFrZ1V
	 mbOlo9GFKLZciffg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b26287cf55-08e7d;
	Sat, 19 Dec 2026 14:47:27 +0800 (CST)
X-RM-TRANSID:2ee16b26287cf55-08e7d
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b26286e55e-f67fc;
	Sat, 19 Dec 2026 14:47:26 +0800 (CST)
X-RM-TRANSID:2ee76b26286e55e-f67fc
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: Jon Maloy <jmaloy@redhat.com>,
	Ying Xue <ying.xue@windriver.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tipc: validate header and payload length in tipc_disc_rcv()
Date: Fri, 18 Dec 2026 22:47:09 -0800
Message-ID: <20261219064711.8518-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <DU0P189MB236926720F0346018B5E183AC65C2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261216145615.10485-1-yanhaishuang@cmss.chinamobile.com> <DU0P189MB236926720F0346018B5E183AC65C2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 18, 2026, Tung Quang Nguyen wrote:
> No check can help because you let an forged/crafted/tampered message
> enter the TIPC stack. A valid-looking protocol header does not
> necessarily guarantee that all fields accessed by the receiver are
> present in the packet payload.
>
> TIPC cannot handle that kind of forged message. So, it requires a
> secure environment or the usage of IPsec/TIPC encryption feature. In
> the case of unprivileged user, my on-going patch
> (https://lore.kernel.org/netdev/20261217083628.193036-1-tung.quang.nguyen@est.tech/)
> will prohibit that.
>
> So, please drop you patch.

Understood, thanks for the explanation and for the pointer to the
CAP_NET_ADMIN patch. You're right that this is only reachable with a
forged frame on an enabled bearer, which is outside the TIPC trust
model, and your patch closes the unprivileged path. Please drop this
one.

Thanks,
Haishuang


