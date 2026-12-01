Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148064;
	b=I5cP+DrgdAMexiFa4uFnlkPFZTwW4w+67fplw+WBWepi0bS8HovuPIqGQE5Q0cZqgRO7
	 9VTDIABjfrkpDDTD8C8gYKQsi6PwSKkOgF0s4aUf1rf73YsWyqwkyCuBunzJ19AisIm6H
	 EFrghhC5PgplvfcfO8cyaScZRyt75xDs3OOYvlWdvm3PEtV1rTunrQlDD3U7Uzk0jDnzY
	 aMdeZEp0JaMz2UVZ/8kR5AYSnDxl7NH+GyW8S8MOc9f+LlKKy9XA9qyVi+EIw1VFyTcKH
	 y6vVwks70osavIoyUupOEb9xvaD8u/qqoErLR2VAbdrRX3qNCiNx8UCGUWFVDXxgjQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148064;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qJ3TVBFMC56zi0pRXKXug+J5kia5ZsV+yssiR5BBfgs=;
	b=uHA+zTzOTlYqU3q28OsM0kuajYoOue5ihocL4Ot90WT1iQiX/ymfNQbn4aP+VXtlne9Y
	 hM1wjxAr5w76DoaNMZQLsNSHwDC1lDIkowTVjDHHArBio/8xlQrKAHgrYGtpdxhHC7w+d
	 +rsWNzffwj1o8YbR6fltLBbETMURKH4bG+ha5/jipBid6LKjHrcN8asC38OeqviJGnRBh
	 3RZXHRZQmLo2tHLivSpOGGZfcWGQzdG63oIvaBbfcZWODXZLeBYVT53D/oBhQGFp+776p
	 M1NfdyHWkLmsGPf5w+8DnfrDoDxrQRPKnvpAxvLe3ECXCfpBm7Wn47U5apgFu9pkH0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VrNJ1QKm;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14ABF606A31A;
	Tue,  1 Dec 2026 18:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14ABF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VrNJ1QKm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=qJ3TVBFMC56zi0pRXKXug+J5kia5ZsV+yssiR5BBfgs=; b=VrNJ1QKme2JRy+g4MU9M8qypDz
	dpbyStjK8nlNlk5PgLvnI3G2GJ6nYNzDRLWH6ErDdeXfE5eAMIyBqJq4GHS1w7O0EjfHJhslYpDLa
	mDpOqmbZsdolqp3Pxmpf2lmEyIFWX2zqgNeF7tUGovsR1djcBn/ZBXIPMMiSDr8MJ7l6t/SOU9Q9u
	5OFMm8A0lbFvgsNwY/1/wrGUssxYwoTfZLkf1UW8cpbSYmJAZn5FsCdNzcZZ76V0DrS1AzlRe66kB
	43VGgwqayRn9vhriOkk8k3ANrFJl/JKjLNdArakNLN3XhCqZioed36D1kCHxZCazASotpzEyX7SZc
	pj5mQ1Qw==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSA2-000000090fO-1TQ6;
	Tue, 01 Dec 2026 18:01:02 +0000
Message-ID: <cb82fa61-f6a6-43e4-ac0a-f4cfee36aa5a@infradead.org>
Date: Tue, 1 Dec 2026 10:01:01 -0800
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
Subject: Re: [PATCH v1] docs: submitting-patches: fix literal block markup
To: Akiyoshi Kurita <weibu@redadmin.org>, Jonathan Corbet <corbet@lwn.net>
Cc: Akira Yokosawa <akiyks@gmail.com>, Shuah Khan
 <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201091552.1462625-1-weibu@redadmin.org>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261201091552.1462625-1-weibu@redadmin.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/1/26 1:15 AM, Akiyoshi Kurita wrote:
> Use double colons to introduce the two literal blocks in
> the From Line section.
> 
> This makes the code examples explicit reStructuredText
> literal blocks, as suggested by Akira Yokosawa.
> 
> Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>
Thanks.

> ---
>  Documentation/process/submitting-patches.rst | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/process/submitting-patches.rst b/Documentation/process/submitting-patches.rst
> index fbd549fc6a5d..23b63882b6bf 100644
> --- a/Documentation/process/submitting-patches.rst
> +++ b/Documentation/process/submitting-patches.rst
> @@ -725,7 +725,7 @@ From Line
>  ^^^^^^^^^
>  
>  The ``from`` line must be the very first line in the message body,
> -and has the form:
> +and has the form::
>  
>          From: Patch Author <author@example.com>
>  
> @@ -736,7 +736,7 @@ the patch author in the changelog.
>  
>  The author may indicate their affiliation or the sponsor of the work
>  by adding the name of an organization to the ``from`` and ``SoB`` lines,
> -e.g.:
> +e.g.::
>  
>  	From: Patch Author (Company) <author@example.com>
>  

-- 
~Randy
