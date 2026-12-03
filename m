Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311428;
	b=PnIrCAO+GQXC/eNCyHeE2Qu8wLnuFmyQLGeE608JgdkWykTPCPLDsLVFC0ymU62jR3//
	 CZvRiWJ5JZTDWHFHMRef9/ILNMXfJFwacHtR2GewjggT0dvVDwD2PGKHfsRfJa2JF6YUh
	 9lsitZfCwXOaniamaT3iVPlPOdQ09XngTdk/b+d8IGNmB1XpWNQ0dfZqpAMuk8o8IVreT
	 lSPYVGs6BfrHx8OLi2HvpCGRavMtgZrMuUETmYPFpYeXwgGAXoFo5VFJld7bS5S+MqDL2
	 bsEOe0Ee3zq4iRcC7nvIzgnKbE/ygRXkiTMVDwLzGjZVYjI42nAkc0ciNIAaJUXvehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311428;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Feedback-ID;
	bh=h5iQdBD33hjc7k+aWDyCbqAF6jZ4IJHrU6opoDrCd6E=;
	b=BG6Ed4Iiav6mAmWWt99wQ2D50eiG5RTPMG+aXS4zE/2iZ+0QFHkX3AYtj+OZRvxdbws7
	 5gKYRvJDxM1oc7J2AeqrSE2T+fILbse2bd8IrEPis5vI378Vk8f2uantJrqnQd7ox/3p6
	 ayDimOSU4rvDOFa4YqvRlaabsrkCfHiTJvixbGKJMkTJaVTIm2Yf0dUnWRUqWEq/OpKje
	 wJ9MAjUwxi5lp3EcbPwENLNr26W4Mg1lEaul4pwvGE9WPUATRsvzwh+tYy1rB+x45Ew0J
	 8MbZxO4ETpEjGyPtqPvUjpoxs40J3DMtEl2T4flOjNi74VukB8JyyC3zVwIhP27W4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=well-founded.dev;
	spf=pass smtp.mailfrom=well-founded.dev;
	dkim=pass header.d=well-founded.dev header.i=@well-founded.dev header.a=rsa-sha256 header.s=s1 header.b=M8ATg7ae;
	arc=none smtp.remote-ip=185.205.69.214
Received: from mail.w14.tutanota.de (mail.w14.tutanota.de [185.205.69.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC08F606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC08F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=well-founded.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=well-founded.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=well-founded.dev header.i=@well-founded.dev header.a=rsa-sha256 header.s=s1 header.b=M8ATg7ae
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w14.tutanota.de (Postfix) with ESMTP id 18D761B67FB78
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:23:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796311425;
	s=s1; d=well-founded.dev;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender:Feedback-ID;
	bh=h5iQdBD33hjc7k+aWDyCbqAF6jZ4IJHrU6opoDrCd6E=;
	b=M8ATg7aeD+xTnlACYwCvYbPvLh4pX7pLXw3akIse0KRuHyWWKMYy1LlwTKxWZfGr
	TyDIMT9NFGKkZGmcJcWTk8khDd+WgFb3hXIQoEldG+TXMfpFbuj2NWKXg1v7J4TqYLm
	H6FpVgAhYsaWRgZdeEI5Smtyn4HO+c4z4J/GI2wkLYPtynakrWpknBBiScUuV1GyYRS
	5LeiousM9NeKveo8UrKYWiTGkFbK5ACVWbE0I3sb73i8+jEWl5r3IvuMOsd8Ejl4APu
	wPIcGBD/g3q9P28ms0jOafg7mxVai09gKilvToeYsvA3jXWLlYTjC1rx90aNmbJd13E
	fqVMuUFgSw==
Date: Thu, 3 Dec 2026 16:23:45 +0100 (CET)
From: Ramses <ramses@well-founded.dev>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jiri Bohac <jbohac@suse.cz>, Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Netdev <netdev@vger.kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Kselftest <linux-kselftest@vger.kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Shuah Khan <shuah@kernel.org>
Message-ID: <P7wVDQe--F-9@well-founded.dev>
In-Reply-To: <axDgWrEy4NTneD4l@fedora>
References: <20261201-bonding-arp-reseed-v1-0-984d4a3991cb@well-founded.dev> <20261201-bonding-arp-reseed-v1-2-984d4a3991cb@well-founded.dev> <axDgWrEy4NTneD4l@fedora>
Subject: Re: [PATCH net-next 2/2] selftests: bonding: test that the ARP
 monitor keeps UP slaves when it starts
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
Content-Transfer-Encoding: 7bit
Feedback-ID: 0163e381fa67fa966160938ffa017803050e57578bb1735d37cd25d20463a96a9bb3a550250bbc5eaa94bfdfd8cf3defcf1aa43859ae980630826bb8230f264e7f:015d0a5cb0e8a5f43808ced771848fee1ff9468754da0ce49deb9d950ebf71ac5c39d599abc252e5d539386e4b7fbcbac6:tutamail

> Since we don't need the NUM_NETIFS, there is no need to call setup_wait.
> With that, we can include net/lib.sh directly, and remove the
> REQUIRE_MZ/NUM_NETIFS setting.

Thanks, done in v2.

