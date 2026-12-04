Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397725;
	b=hwRsLMKJOtmxrsIQds8dZK7LltAvcZCuPdIWzB3YCWzO9dUWN99c01AqrFLlJF49Vvlj
	 YyIfnEQW83vhLRryJ8rAwmxXJkWfh1WIvSW6mlWSnXI+f47d/dwYq/aPoUuZsVYiQUCy0
	 /eci09z5gjZ6SFGhVSTW9hQr13y3ECTSX8Ade8YUJ6XjOtzHbavQWBKJiTUYbuWQvoGbY
	 3Qrd0+UfLysGmxIyau5eUoMH6srXxkOSumlSGVbD+7FhUy0Tj3pDNoGr4Fht7cK3ORdUo
	 V3ZIU9GnjR0OT8K/iMKkAHAXGEN/oMz3jO06sC56mkGU8+rW9dWV6gm5S40phwDbM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397725;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=TdVGVLqkw1sDFDMyBTqtmTkkq4jqRSc8gAPnS1m8/5o=;
	b=Ywb5GDHjODtCfnomK9ptU7q9isYIJ6xnWdRq88M+IZZ23b53o/8ro69J161XDufUocbZ
	 FubAfvqRka8bpIrxOc/80nMK14Fc2wtFQrHgkPW79cBuE/su3Sbct7rSdAI2waHUNSV+r
	 XNUmK4SUvKYRYfCFXfelFaagugK6fS+742FLDSlc0fro9eMY/B8FxPazQ9Z2hxl5UyyPD
	 spLWbxCxMogve63KV3TZY7ffLhsBJajvId0Q20O3lmXME5i3Rj8pAFQR5c9+0z5IChlbF
	 lWGG3nqIqRbmdcBdgcAUzbHQM3zWTe76YjQu+NvLQKsb4OD2K3JoeOrdIPdLkYq7ZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=gh5NU4jf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RJaLUKc4;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76725606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76725606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=gh5NU4jf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RJaLUKc4
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 98FFC1400140
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:22:03 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:22:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796397722;
	 x=1796484122; bh=TdVGVLqkw1sDFDMyBTqtmTkkq4jqRSc8gAPnS1m8/5o=; b=
	gh5NU4jf9BW8VZ3iY0vbi0NaoxTaE7cBYMS34fhc1pnuH5NHFgPTqmVA8eFvwTEq
	cLudpEjs1EiFB8riGLR8+Bxw9JP+rNsfwxwKznKGqgEWGyF5JYakTpoRQSLagSo/
	WaG0QtgbEdRuIkaKljVZxTrI8b715/w9Wx1sUVAyt15phmFUjv0/lsCkdz7i/Pn8
	4xGI1wERrKDlUwSiLLooR96uwns0+/BNz0oVw023Rkv9Mr1Z21qGs7giExoDkyQn
	p2MBMgKEyQ7SVaLD5PssCB2lD8oqcgIEYMNrQFHr9bO9oP1++OeU9uB9MVOT9O30
	3BHS0mLljlcWSNV/6Th35Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796397722; x=
	1796484122; bh=TdVGVLqkw1sDFDMyBTqtmTkkq4jqRSc8gAPnS1m8/5o=; b=R
	JaLUKc40SuchYjUiPFsr+Rf15JS2W017YSEqYFwDG6ucobYo/gDU47nkbOq+8rnr
	RUXlqrvb8pACDQKXnH6rC7Ww+5pByLI33mkDRNbiRJe8O82pElnk8vh7AbRMQOPF
	Oe3tYmwZw6qjaA55R3B18vgLd4YtP3KIwU115zAh1Olf9dObDUzvdbr1iIVgjpG9
	T47703nJLb1gmUaCMnyjIT0MNvyJGPiXTramjixEHK2ppawTr1tpW5PCVxuCVk8K
	N/AV6V48220fy+2uvlSiU4FeO9mQ3UoEHb8N8q5q68410Jsk/ztxKPD5l6x/a+RO
	tM1ccqMskbV8h/LWVSOQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796397722; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:nRWIq7gzfFsa55v7LXGYyMolg/6QeJWEF++z703W9vkZhbM
	82xe2/w2y8JTK+aFJdGP5WNdBYSHxs44gQNutl2ysKp0dDTF3rAH2yK6rSFpHXdC
	8KGMh+5pB4r8Zc/d0TquHwZOnc99jR7NZWU4X/WCTQ6rGxwKwYFEfyOdTpAI4ZIs
	FlsYAjbbwTJXzXggAu2XFeNAux20LuM1veWH1IzjfpUR+18pjiP9PQV/9aw5qw3+
	5RArI/GVy/QhaR4NTvgH8v+2kV+0SZlqguR4gpugdPa+XmFxG9BIDeTgzPCsLMEX
	/Xwo5XuPnTg8/pePDzVbZTIKDrjeyUVeN13UZ7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:e+PmJ82IO0qyMS+U9+y2wnBp9OJ1muZmiKp5YsavWoU=:JtGpL6assNn++tZV5fC0zhyvZyE8aw7PCfOHYe0lUCw=;
X-ME-Sender: <xms:mtoSa9HibrZAuEC4_mjoSMyWGPyNBMjrLzu37AysAnmPGdv361IzRA>
    <xme:mtoSa9IsOX8hGdohyhUKc1wIv8w94gB7fJmmQ7W7f6WZEnxJYxiadjlJjjJK0KDFE
    zIvKcnboDVWVnSnlvbczmIE4EGYsTiBUcQRrGsKEf3v_LKy1ycx1ug->
X-ME-Proxy-Cause: dmFkZTF4dBr6/UNVpTwmHYLJh3FnPjR3L/GPbSe319a7RpAWYX9l7DXgABxn4z3hhQarA1
    Q91cs2IV/8U+zHGC+UVaVpQyMzsEkd9d9r51OKTAyG40cSPknNs4rurTUTEY2TGX5qHAKp
    kyf2gGhAcGehUys7UnDS5a72TJ+YDTFEINNHZBNNLNLw3n0UN8BxkpN3f2w4x6CY6LaCL0
    VbovoHnXQT54dF+FEI4AC9MFh1xQ314XeYvH+GuM7bQxkrIkuQHI6WnYRFy34IA09Zk8pw
    XukwADqTJrUd52uy4FU29mKiEDdYWw40UKVwrZvthHe70bBB1kQ0dWM1CshIcENBkT4HIO
    UpSARIi4bpy9jfUHuwQRzg4nr9yqPvwJ8eQjsEVzgeFghP42h7lipIQUuyzmrjP9y3mkbo
    ed9cGXo/cQBCyaXCu/9Ft5Yku7M+rwOMcuvAhEG9dQcSXEcJZCptqsBuEr1VFsxmhWz9Oz
    FN/jflq/r3SG3x5hdOs1WvQpPhrUsU9bikF+T4ZWW3oFryzFkGOS0rOjYz7q2IQkLm5Yk/
    MnElMCqqJ7W8QDClZwHbP0nj9lctEb5Wpsxl58VIXKH1Igbj1QeCJnuKqEi8aFEYuwK2Qm
    +huDOv3TBho1MGAsHADNttkS5+LUQkhF3BFB4b3bVxx5A3GfvoX472klfuRQ
X-ME-Proxy: <xmx:mtoSawofkKEd2KuhDOs4yEDSG3MxC55O5EcyfF7d7CGdnEQgxwCRAw>
    <xmx:mtoSa443Ro5C_bSDtuRIc4p7BGzNRUAoTHOJnzhHGkqLT1UJImcROw>
    <xmx:mtoSa3cX--9lQeYrNmvic1MYwyEzkKme38eog3vH0WANiPBXWE30Zw>
    <xmx:mtoSa95VYSdnugiFYj3kw3ItLGDbl4LZRBYyW7vRb7FGrkGiumgGgQ>
    <xmx:mtoSa4hWfmeG55o218Nx2TAHBTKR84UYJwImfMJ1BtOGA3APDXrcFJLb>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 33A582C00085; Fri,  4 Dec 2026 10:22:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A36up5OgNS3k
Date: Fri, 04 Dec 2026 10:21:41 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <4a5b3ae5-bbe9-42c1-baaa-c28f037b357e@app.fastmail.com>
In-Reply-To: <4f7aa869e791ec25a223a4aa8df028ddbb0f63aa.camel@rong.moe>
References: <mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-5-mpearson-lenovo@squebb.ca>
 <4f7aa869e791ec25a223a4aa8df028ddbb0f63aa.camel@rong.moe>
Subject: Re: [PATCH 04/13] platform/x86: lenovo: think-lmi: store attributes as linked
 list
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 4, 2026, at 8:30 AM, Rong Zhang wrote:
> Hi Mark,
>
> On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
>> Use a linked list for storing attributes instead of a fixed array.
>> 
>> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
>> ---
>>  drivers/platform/x86/lenovo/think-lmi.c | 55 +++++++++++--------------
>>  drivers/platform/x86/lenovo/think-lmi.h |  3 +-
>>  2 files changed, 25 insertions(+), 33 deletions(-)
>> 
>> diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x86/lenovo/think-lmi.c
>> index 6580b1401f01..7a24985882ea 100644
>> --- a/drivers/platform/x86/lenovo/think-lmi.c
>> +++ b/drivers/platform/x86/lenovo/think-lmi.c
>> @@ -1249,6 +1249,7 @@ static void tlmi_attr_setting_release(struct kobject *kobj)
>>  {
>>  	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
>>  
>> +	list_del(&setting->node);
>
> I guess you need a scoped_guard() or lockdep_assert_held() for it, but is
> it useful to keep the list in the first place? It seems that no one
> touches it once probe finishes.
>

Let me know if you mean something different than the below

The only reason for the list is because I use it in tlmi - and then I can keep the same structure for both drivers. It's a weak reason.

In tlmi I need it as there are settings, platform settings and functions - and a list works out quite nicely there, instead of maintaining three arrays. I thought I could use it here too, but it's not a requirement and admittedly not really beneficial. If I should just leave it unchanged I'm fine with that.

Mark

