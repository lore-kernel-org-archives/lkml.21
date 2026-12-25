Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163823;
	b=l2PRgPDEaT7aLEWu0SaDlgiGHmzXvDKbY27iATRh/aYuVOtyJXJL6k8sm3igHzgWZc/P
	 j3eKPvlhTjZIWkof5Pp20V57H/OZrtJ8MHWgcoxgx4WxyINxDqCzzMONh1ueNIOv4fmWU
	 yZavjvAzB80G3LilObwl12iVVrK2jtlfi0TmKElDLX5Mv+BYsdISyhXYYKAtyuTzFS2AQ
	 mwqyv/BmBnPOwWXoNr1gUdw5YoBo+a16LbxOER1ne/d05pMabk233g1JREQTR5jop5Osl
	 Nni3h8f1G+vVeJeNHLAloDqYlkJ7TScnsi4unKv0PsKX32Uh7ZPe13Efw7+KhdBtgxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163823;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GdllAMd+dCn6745Rat7Jz4rbWowKWkr7U4bd294aqro=;
	b=aD/SMHN6PhlOrbFy12RH2SJPA14Wmr8UfacidnTkZ02271bVYFsXgx4E/B07J52cDbEL
	 kNSnPE4ZU1oPYd1rP1RXIWqfhewdXce4rz0/WuOIqa0uLDzbOBT01eaPWS5o9D1Ni7g0O
	 neR1vqvKel8NFHSPQFtXgNqTzMGiWrXuILftU0T8p101g+Q/Ep6Jm82MBQ7oW8meOqcus
	 PMKYZxQdfVtwxr2QOlROaREXD3JN88CKhP67mxUeoVAV1WjtVQpfUmlIHKnP7fBZzaRnC
	 JAq826k3TI14n2tKN5PX725JVLnjumTMl1URDRw6kBAlWFyazzybMj0m4Ol7vlmZbWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=tmamKru2;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603AA606A323;
	Fri, 25 Dec 2026 01:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603AA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=tmamKru2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798163819; bh=yTMtbg3wkUPWl4y1ZDJIsJDC1Wj2tYby+TFsx6Xxgis=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tmamKru2nf8lkwUXJtKPH3b5nI8fw738ZZSw2eJQ6tEwNvBIKADSxS7rbyi5D+POZ
	 CWufE9RiFBdI/6U+53HkXUHfNetsm+hB3fyme0BD0aYJk56dEqe9aMXi5caHqceTvf
	 GJk0sdAVb5T+0BxUAa5AZ/XvXa4AY7yj6OkHKFMX0jxeDg6Cvj5QUbBNIIxfUUjijC
	 /jmZGOz3fB4vpbZcUaH7P+UCFjOlmLC07jrk1weHIsolUDbJq1jA6eRBBL0nOHxogb
	 zFBT6mouhheNohnCmQRtA51H9Oj0Y+de0ZJ1MZEPNkSEne3xqX3DaKmZ7JoZeQuL9U
	 8a7OAgRMLKzlw==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id F25833FE; Thu, 24 Dec 2026 19:56:59 -0600 (CST)
Date: Thu, 24 Dec 2026 19:56:59 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org, shadow@lists.linux.dev,
	libc-alpha@sourceware.org, linux-kernel@vger.kernel.org,
	lwn@lwn.net
Subject: Re: Linux man-pages project maintenance
Message-ID: <ay3Na8hSFiYs6Ozf@hallyn.com>
References: <ay2sbs7hA4yy04_x@devuan>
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
In-Reply-To: <ay2sbs7hA4yy04_x@devuan>

On Fri, Dec 25, 2026 at 01:08:42AM +0100, Alejandro Colomar wrote:
> Hi all,
> 
> As you may know, I've been maintaining the Linux man-pages project
> thanks to an agreement with several sponsors that paid me for working on
> them, for the last 2 years.  That sponsorship agreement came after
> <https://lwn.net/Articles/989215/>.
> 
> That sponsorship started with a quantity on the low end of what I had
> proposed them, on the idea that companies didn't have time to look for
> more money, and that it would be increased in the future.  However, not
> only it has not increased, but it has stayed the same, and inflation has
> certainly not stayed exactly flag.  Moreover, we've lost some sponsors
> (from 5 to 3), which results in the total quantity having significantly
> dropped below reasonable levels.
> 
> On top of that, the renewal process takes several months, and I remain
> uncertain of whether the agreement will be renewed each year.
> 
> I was also getting some money from Google (thanks for that!) for
> improving the safety of the shadow project under the program at
> <https://bughunters.google.com/about/rules/open-source/patch-rewards-program-rules#open-source-patch-rewards>,
> but that also seems to have stopped (Google doesn't consider the project
> in scope for that program anymore).
> 
> I thank all of the sponsors for these two years of agreement!  It's been
> a pleasure to be able to do this work during this time!  Even those who
> dropped from the agreement, I understand the situation might not be easy
> for them, so thanks for what they've done!
> 
> I'm sorry, but I cannot sustain this work economically any more, and
> will temporarily and indefinitely stop working on both the Linux
> man-pages project and the shadow project.

Thanks for all the help along the way, Alex.  And I just downloaded the
latest man-pages pdf book this morning!

> The Sovereign Tech Agency and other entities have ignored so far my
> requests to get sponsorship for this work.  The Linux Foundation itself
> has also not been part of the sponsorship (even thought they've helped
> deal with the sponsors).

This is honestly weird to me.  The whole internet is abuzz about the
burnout from open source maintainers.  It seemed like these efforts
were a great way for these agencies and corporations to help out, and
I greatly appreciated Google's willingness to support your work in the
past.  I hope someone steps forward to fill that gap.

> As I did a bit more than 2 years ago, I'll ask again: If any company has
> interests in the future of the Linux man-pages and/or my work in the
> shadow project, I'd welcome an offer to sponsor my work here; if so,
> please let me know.
> 
> 
> Merry Christmas!
> Alex
> 
> -- 
> <https://www.alejandro-colomar.es>


