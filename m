Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850310;
	b=DWS5APmtzcv0DG8VAXtTnpL714phkwZr3ZHYzCOqMpssmNfYj5t2z51avtJmZt8bMoyj
	 pynuQyFWkncmKvP0ciWXRFra073bxCjXp5rbN2HiFsoIUtimCTJ6ziBC4cXDJkOnPANZ4
	 vvrjUJCHw8j6pG1MgQhCekgS8V7CWypsvjel9r5hWzZRZxLyIlPt9v9b/Tz88I+YSbNjh
	 1wm7ROPyKpXwXRtXE0wjRnJPtkXPquHXD7cQvPVCs/lvrBUCYCFs6WMWlGWq1K7lt+iAJ
	 xy4f0/HNyibUo/hGNEcz9zReFp8yk05gFpUaypAK3ddvjtgBWRuddPoLHOsTgY5eIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=f60nKPQA0eUYJe6ckGc9yR7FBEjTLviBNTol7UbHd7U=;
	b=sm+72CtBLwnHmhmUuBZEX1SOS3w7Ss02d0QJN9gT5/oeUy/sgaTBKgC0NI9oHFnTggOU
	 O/F/Mf75cvLIB3f+qOQ2RxTsbtaIX0Oi5hBseEnGtg1yT19ZIjvsRK1f8JNde0KAsNz79
	 z+gmE+BHY9RfxEFlKUmLHNj5JAYlsHB6G66psjbWLwr+Q5yzh/pQ9qJxAAh3oX8cxyFLM
	 AhS7TS72Msnm5+RpLT7NlxYUVrmYnro8W+lLVeLve2tpnEplMyrmFqt3KOf1evj0JOLvm
	 SUKptSO72tdV3YBctYY/oxlHqjDeGyhSD0XvmRfGKVUZGt/d0afs20I1++9wM94/Y9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgJdtHL6;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73431606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73431606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgJdtHL6
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso749335eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850309; x=1797455109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f60nKPQA0eUYJe6ckGc9yR7FBEjTLviBNTol7UbHd7U=;
        b=LgJdtHL6OkB+CBE4wyb8ZbhqYOfQvzrdSWZy+kJW6JkXRo0nTY8fvy8A19ttIcjri4
         s0xF1KJxjtX/0EyoZcHhvcVvS/gYlZ/C02ylKJVWaJOHNe+FZVnEmr4KQaWuwAbOib2t
         NOWGXrBYtAtrWVR6so9lYsfvrpN3H6jZyRKUgUdOH+MCsMSL/WJKsKQ270xybGjq4Y4/
         CUhGsECmFg4WKhiTX5ROVFuYtzV9o4ph6Wg0+7Klct274N3idqYLt88fOriVPQAkIP+H
         bU6nIGSYjwViR3fX7UT8WokhxzXMpXsQ3tA2hNVC4Xx9lX8kjIHtGJENWvFFKV+mZxG7
         2ajA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850309; x=1797455109;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f60nKPQA0eUYJe6ckGc9yR7FBEjTLviBNTol7UbHd7U=;
        b=D4ltgA2L9HPxKxgZ1AiEuQ3NbUwEyNTi8gj42TqMhHoBJhmLzajJO/EBdcOcLF2VMx
         JbDql+Y5Qo4sQ0Iq+YqF9prwp077/D+oAhU0sMEtqjiZecw1LbtGhjlnnC0awZexR9OL
         O3SHdPjFkOw0cIfkgbA4TCIaD4FxqRJvnNVF2OnuaQEK88SDuZcJMHZSGR28AAH7XCi6
         p7z1lrUqjGJ5RN/ZOAXnOo4i6ylKXDtmG1AJ/Eom+8CLx1tjnTRAoy3t1Qy+bd3zPu9K
         DQe3vro7HOjSWn/kIF4WMEcbMnYybRzc4Qi1b9Pnpj8V6Vsw3ZUH3MTn8w8M3G7Cl8Oz
         Unmg==
X-Gm-Message-State: AB4q+uFoxQMYnsicSric9HdkiI+uZkSsJ9ZKGybu5+VUXX4AT/3K5pgH
	e6VedNF9NluzXX16OFHjh/5XVBP6tjQgwRZ54PtsuT0XQCS9hsh6AOQQ
X-Gm-Gg: AZFdTZdb9vHBg96NtQfAhT2lLzHYoYeReyv5OMOa3WiUgx60EwUTSmHQCqsPh29ClwU
	ATD4PizbQORr9k3xq0wkHAuNXvYXGLcuANRe3ypqdC5bQAoZtiham1vWkyDto77qxfmv3Gb3ocJ
	5bFz4L9/L/kGlRd9hRF4DuDpVouaQg69ePHLQCCyHV7g09jWCoC7VYpYWKcETTFmpA+p4eaO+Er
	QHUCeK+o2WXuI3CP1M5cCgRoNqtJy0e8qSN7803Af80zUJN0pL9JRMxy/WGZyt6gOh0GikRf5iU
	eiOjjT+lmSv6cevc9r6zK4+Z1sw8A98qaPBSm/3dqX9RoTuuvffIteo6Xr0JP/jMvAPGTXcl5uW
	X0QbpHfqVY8RlDZSCzsGrDRDYf0YIPTW7mlLaG1A/Q7hDYIeXW0cSYCswPiOxDG44DUooMSnSm+
	PESfQ/T1wMY8L8C3+YLdcqCKEDuK1Qg8Lm1Kpof5AUZgwvzX4RnkEWGjncVt+flyhXzS2VRls3a
	Abqy9yJvO/EGfY2xqeEfbQoHoSNwySntc4r2jWtNP/oZy+cN5Bq7TX2zuRowZnmLYma6sOBmS0T
	qEC0FAcvgs37sTtRsW/Mswo54OJmmkcc1VgF9BNSUvtOeDb3j8vCqEH7COFFZQ/z9TXHgfpvToP
	XqfUyrQWuZTJAYfHYOmATlaGAcNns1mpAG//HtpMwXbQIDIvptPWkNuwo2lmtF7BQSkgZQd3RSb
	m0eDhHcD2S+Q==
X-Received: by 2002:a05:693c:87da:20b0:386:c850:1f25 with SMTP id 5a478bee46e88-389bc522ed0mr3894410eec.21.1796850309391;
        Wed, 09 Dec 2026 13:05:09 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm11630136eec.1.2026.12.09.13.05.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 13:05:09 -0800 (PST)
Message-ID: <913e4546-2d70-41f8-8e05-1a68d74abbe8@gmail.com>
Date: Wed, 9 Dec 2026 13:05:07 -0800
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
Subject: Re: [GIT PULL] soc: deprecated platform removal for 7.5
To: Arnd Bergmann <arnd@arndb.de>, soc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Russell King <rmk+kernel@armlinux.org.uk>, Vladimir Zapolskiy
 <vz@mleia.com>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Andrew Lunn <andrew@lunn.ch>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>,
 Robert Jarzmik <robert.jarzmik@free.fr>
References: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
 <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
 <bc0047b7-b1ea-47a0-b73c-2e7302952189@gmail.com>
 <d071a834-353b-4552-bbeb-19bf4ffae3d1@app.fastmail.com>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <d071a834-353b-4552-bbeb-19bf4ffae3d1@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Arnd,

On 12/9/26 06:28, Arnd Bergmann wrote:
> I moved the riscpc patches to the end of my series when you sent your
> patches originally, with the plan to upstream the other patches first
> before restarting the discussion on riscpc.

That makes sense. Thanks for explaining.

> I personally don't think there is any point in keeping riscpc alive
> when gcc-8 drops out of the list of supported toolchains even if
> you have a patched gcc-16, as those patches are unlikely to get
> upstreamed. The lack of atomic stores to 16-bit integers breaks
> assumptions that both kernel and userspace depend on these days,
> which is also the main reason we don't support Alpha EV5 or
> earlier any more.
> 
> Paul McKenney was particularly keen on phasing out riscpc from
> the kernel in order to get to a more consistent memory model that
> applies to all CPUs and have the ability to rely on 16-bit atomic
> stores in architecture-independent code. The SCSI maintainers
> in turn want to drop the acorn specific drivers because these
> keep getting in the way of treewide cleanups.

That is a very good point. I was just thinking of this issue in terms of 
missing instructions, but I just realized that code could get preempted 
in the middle of the replacement instruction sequence. I'm not sure how 
I didn't think of that before.

I was not aware that the Acorn SCSI drivers were making cleanups harder. 
Thanks for letting me know.

> I was also hoping we could remove riscpc along with sa1100 and
> footbridge because that frees up a number of features that are
> only used by either the CPU or the platforms (OABI, nwfpe, ISA
> DMA, Acorn SCSI/network drivers -- the total is 30k lines of code).
> If you actually use yours, I'm happy to wait with sending
> my removal patches until the next gcc update forces it out.

Neither I nor, AFAIK, Karl Mehltretter (who wrote the Risc PC emulator 
capable of running Linux, using an LLM) own a Risc PC. Risc PC hardware 
is vanishingly rare, and when it is available, it is very expensive. I 
was doing this for the historical significance/coolness factor.

I was planning to ask people to test on real hardware before merging 
more significant changes. (There is an active Acorn forum where I could 
have done so.)

Given the fact that the lack of ldrh/strh likely causes things to be 
broken in subtle ways, that none of this has been tested on physical 
hardware, and the associated baggage such as OABI and SCSI drivers, I 
say it should all just be removed as soon as possible, preferably at the 
same time as Footbridge.

Sorry for the noise caused by this pipe-dream retrocomputing project.

(Side note: there is a third-party CPU card called the Kinetic which has 
its own bus and memory and is therefore not subject to this issue, but 
it is even rarer than stock Risc PCs. Linux also does not currently work 
on it because it does not know that the card's memory can't be used for 
DMA, and the fact that no one has fixed this in the entire history of 
ARM Linux indicates that there are very few users of Kinetic cards.)
Ethan
