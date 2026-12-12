Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797104386;
	b=2Ls/CKqfYEDG9CX8VxoEGvxT1870bIZGC7z1hqpyr1XTdidy4o6wPJk1MLIK8zokx2E7
	 YZkaNsr+sBgrOgWYJ9O2SnQpYeAjKse8SQlVkuck+BZpv5fsWgbWOIltVV3KL8g8fYZQP
	 o99eeKlNKdd4EAkLfaqHHj/xdNqKzbeHSNLzPd0d+EFpzGdBFBFoae6KK/ZFX+c8+mlyr
	 QnNs7s9ALt8VevNwmLTv0hndr0aRosbRx+4tXvTlxFFaYc+DRbdL/fwajG7nmFp7rlUqT
	 rOS9w0gCep00LnY7GD9dvI9QV3gPzJQtIdmiJRJCYVMufin3nCQlJ4XGIoU3XXZw6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104386;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=3NKwV8/y8v8uMzqAhrMArPePSMC8MIlKBYXU7G+1/zo=;
	b=VSMqSMDYRCKVZlBySfkUjd7iIVreFkZom0ivLFZrgN8CT6iisUzc7zaHb1YJTfkNsEA7
	 WJekCVjRkkOaJd/TbR0u3DDeaTMEXuZ96QFbTqivvPl6E988AQVyloyN8NGXSzQVXQ+Y9
	 XLzepTFAiMaLDh45VNt5OTpFB649/Xcgd94ySUN7Mc2sxqxZpHHeRg2tsVDqNp+9zvoSv
	 9iQCeM1fiHzPR4w6vo52AMxdj0PEOKq1l8cWWv0+s3ZP1UjlhLF7yUzNXTqOWqRnvg0Jn
	 PNtigddtsfseVxEGJKqDv2d+llOH84z1+e4GmR+PXLW6qlkZNAVvMV0iiPV/6fchHRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=VMQdhqoX;
	arc=none smtp.remote-ip=91.218.175.80
Received: from mta0.migadu.com (out-80.mta0.migadu.com [91.218.175.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11FB606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D11FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=VMQdhqoX
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Vlaq2CMZ9kawSH7KWXcqCkJic5jnmm2t5BmI5opoYs4=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797104382; v=1; x=1797709182;
 b=VMQdhqoXKTm+NP3wiVtAitNCoywH+JzjT5xf7B2JbWVAUbKFqofL6vnuVQdzj018Xu0gSsNf
 NVnxUWiiCneHs9OZo5fQ8DiM3H3Hu9ATmj0jc7XYy5cpRjz2vprbx3Mhu3i5NStxAXEBqnkIuRJ
 bOz+9hbo+HAT/FCPyqaTDpFVULINjfRRilNMx7CwJ+ZW5cL+DaqyaqqZU/QoQ3wwVMeuQ68PMvs
 pN6kx1FmQkidF68Ao51UZfxlUy2JavvS6sLhXpoh+BKpWHpbDoN5xYO7wMh1zJBzCvXQ3P48rdT
 YLCgnyIZOzg2EUnZsF/ApDOqEQBvjEQhfp62YXUAyQi1Q==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3e67b8941289efdc;
	Sat, 12 Dec 2026 19:39:42 +0000
X-Mizu-Trace-ID: 3e67b8941289efdc
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 20:39:41 +0100
Message-Id: <DNJ0C3RQWO8T.2U4KCRNB9VKHB@cknow-tech.com>
Cc: "Sasha Levin" <sashal@kernel.org>, <linux-rockchip@lists.infradead.org>,
 <stable@vger.kernel.org>, <regressions@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Diederik de Haas" <diederik@cknow-tech.com>, "Sally A.haj"
 <sallysocial-int@yahoo.com>, "Eric Anderson" <ejona86@gmail.com>, "Lee
 Jones" <lee@kernel.org>, "Heiko Stuebner" <heiko@sntech.de>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
 <DNITPDG39IUP.197T1I5NR2I4Z@cknow-tech.com>
 <DNIX5J7TLMLW.26H2DY7MLVKW7@cknow-tech.com>
In-Reply-To: <DNIX5J7TLMLW.26H2DY7MLVKW7@cknow-tech.com>

On Sat Dec 12, 2026 at 6:10 PM CET, Diederik de Haas wrote:
> On Sat Dec 12, 2026 at 3:27 PM CET, Diederik de Haas wrote:
>> On Fri Dec 11, 2026 at 7:21 AM CET, Sally A.haj wrote:
>>> After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook Pro
>>> (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware off
>>> completely.
>>>
>>> Symptoms:
>>> - Userspace shutdown (systemd) completes cleanly in ~4 seconds and the
>>>   display turns off.
>>> - However, the board remains partially powered: faint electrical/coil
>>>   noise is audible from the underside of the laptop, and leaving the
>>>   laptop powered off for 2-3 days drains the battery to 0% (observed
>>>   twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
>>> - Booting back into 7.3.5 and running `poweroff` powers the laptop off
>>>   completely (completely silent).
>>>
>>> Hardware & environment:
>>> - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
>>> - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-power-
>>> controller)
>>> - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
>>> - Boot: UEFI + GRUB (Debian forky/sid arm64)
>>> - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64 7.3.5-1)
>>> - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64 7.3.6-1)
>>>
>>> Suspected commit:
>>> Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff change is:
>>>   128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic
>>> phase")
>>>   (backported to 7.3.6 as 725b4ba6e592)
>>>
>>> In 7.3.5, rk808_power_off() was registered in
>>> SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
>>> local_irq_disable()), and cut power cleanly on this RK3399/RK808 board.
>>> In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic phase, using
>>> i2c-rk3x polling after syscore_shutdown() / local_irq_disable()) fails
>>> to power off the RK808 rails on Pinebook Pro.
>>>
>>> #regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516
>>>
>>> Happy to test patches or collect additional debug output (e.g. console
>>> logs with `quiet` removed) if helpful.
>>
>> On my NanoPi-R5S (RK3568), poweroff does not actually power off my board
>> with 7.4-rc1 (it actually uses more power then idle :-O)
>> On a 7.4-rc1 kernel with 128115b520c6 reverted, poweroff does power off
>> my board again. So that seems to confirm 128115b520c6 as the 'offending'
>> commit.
>
> Just did another test with 128115b520c6 restored and with this patch appl=
ied:
> https://lore.kernel.org/linux-i2c/20261127-rk3x-atomic-transfer-fix-v1-1-=
076c94c07241@collabora.com/
>
> That made poweroff succeed too.

I did similar tests on my NanoPC-T6 Plus (RK3588) and with either commit
128115b520c6 reverted or the above mentioned patch applied on top of 7.4-rc=
1,
my NanoPC-T6 Plus powers off properly again, which in turn means the 'power=
'
button at the side works again to power it back on.=20

Cheers,
  Diederik

>> In case it matters: I'm NOT using (U)EFI on this board.

