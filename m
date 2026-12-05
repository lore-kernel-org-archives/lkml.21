Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796445426;
	b=WnN4VBa35t3Fdaf3LkTQiHu7sx8HT/ofEboSR8Z8DZV1E+2laQybpTJeLJG55Sg6sF6L
	 IW6OcaGobwTD+zQf0fMf9ATE4BBTQOd3DV8CFdwE++xerAl6etJ1DSvqjW9HBzKw9ftDT
	 /7ND0WJq6ZnFOgOoFjGwR7xywoNLHzI/WF99hZYA0/SZDykHcaRsTovcQv+h8A2HkaMA8
	 CZHVf0iONQ/DjNWRkz5nOslZY2QVYmRBb8/Ire5jvKyTuPVyodaWTwKZypAev5a8w6oV9
	 YHXVZ4xUx/O5XrRVTzYOmE1FLaAWi1xRv/AfcIO9/xQDSUENIzDZjuU7T8sQzxGGpbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796445426;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=3E2WOBIGZE0xUv8iarLsI3RIEFbeTyWoK2jdoPZ4Uww=;
	b=ciYTsFjPTG+EFbf9fPJuJR/VudS4cBy8J25dIqIbvJJzIgBVUXLfDNlDC2f2wZGvWLDO
	 BCPSVt1Yc4jkxhjoTzOD8IZSE9oIt63ZY8pjIJm4zARowOMwAJjpyxIBM3FsDMix+V3Sh
	 L/RE2oPnXdN2xEDpCQcsejQv6pIYAynA+7CLTR2Wgk0LdaM2olI0hYibBE0+8H8J+SStz
	 lBD3pS9cnSIfu9QukCFDKO2P1/fTKUZyYMdKbCILT7lt9S5OZ6eg2dVgHBcP/HDfmlW+7
	 78BTiS/tWlNNDjKXdYx0q7wGCLVypVTwpHaC7eACBbeyIR5wQZy2dKFLQA1mA38sKYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b="GX/ZU0n0";
	arc=none smtp.remote-ip=188.68.61.103
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CE5606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4CE5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=GX/ZU0n0
Received: from mors-relay-8403.netcup.net (localhost [127.0.0.1])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jhFvF0jQQz8Wx5;
	Sat,  5 Dec 2026 05:36:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796445417;
	bh=r4hgQlSDSAGCgHIcuJE1eV9Ou0I+zGNXdRNDSKItPj4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GX/ZU0n0Quqwwy3IQHzbVTuqIkgyvlIY0WChqm2YS6FdY5WFoFXhHAyWpju8DaSa5
	 K5JGC70w4b8CN9WbcNN3icJgvL3yshpdIWNPwxB9jRpFJ3BFZsHJm5Fo71jdWgADVC
	 h/o7rCFmXjxu0OvegxH1xSi3cyOinp/VXVAZKI2jcB01zohcK8yRb9OwgIl4kb0a7X
	 OJ633uG1hbPrQaDBdEDJAxe7xXE+mgArOyi0wkqBkUl0IgH4dzz3bKlso2/XsR9y00
	 PNWufEVmT0SIVSmYfzh58cfFYzloQa7q6giksnOUU2TIn56PzFl0s/62z1hJ+FCeQe
	 Q2EE3m/+JwEdg==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jhFvD74TTz8Wwf;
	Sat,  5 Dec 2026 05:36:56 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.899
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jhFvB2YJRz8vKB;
	Sat,  5 Dec 2026 05:36:54 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 2EC125F8B3;
	Sat,  5 Dec 2026 05:36:49 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <5f21cb75-36ea-4fab-860f-b3a6f3442fb2@leemhuis.info>
Date: Sat, 5 Dec 2026 05:36:48 +0100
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
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
To: Lyude Paul <lyude.paul@maintainer.cc>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 Marek Vasut <marex@nabladev.com>, Li Chen <me@linux.beauty>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Ole Carlsen <ole.carlsen@tutamail.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20261025213027.842978-1-marex@nabladev.com>
 <b27e10f8-840b-47ca-a5e6-50db3a73313d@leemhuis.info>
 <19567e04deaeac6d444ccc9fc0ca61a8dd348d47.camel@maintainer.cc>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <19567e04deaeac6d444ccc9fc0ca61a8dd348d47.camel@maintainer.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179644540984.784531.9579477020891829156@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 2EC125F8B3
X-NC-CID: 0TjSw6vSP1OVdsLCEgX/mp6i+dVKSP7GRNF/J8W2Vv369/WHVKM=

On 12/4/26 22:48, Lyude Paul wrote:
> Hi - did Dave ever pick this up? I'm back so I can look at this if not

Lo & welcome back! No, he afaics did not. Ciao, Thorsten

> On Thu, 2026-11-26 at 08:58 +0100, Thorsten Leemhuis wrote:
>> On 10/25/26 22:30, Marek Vasut wrote:
>>> This reverts commit 310326bb7df4bba094a3fc60364c641c547fd923.
>>>
>>> This breaks shutdown on ThinkPad W510, without the offending commit
>>> the system normally powers off, with the offending commit the
>>> system
>>> ends up spinning indefinitely and the CPU fan goes full throttle on
>>> shutdown.
>>>
>>> The behavior was already reported in debian bugtracker multiple
>>> times
>>> for various other computers too, and git bisect lands as this
>>> commit.
>>> https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1141969
>>> https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1146033
>>
>> @airlied: given that you recently applied a few nouveau bugfixes,
>> could
>> you maybe pick this one up, too?
>>
>> I'd even say it's eligible for -fixes, as I'd say this is still a
>> somewhat recent regressions and the fix hence "should be expedited",
>> as
>> Linus said some time ago[1].
>>
>> And to make it obvious: this will reintroduce warnings during kexec
>> the
>> commit being reverted tried to fix. YMMV, but that seems like the
>> smaller problem.
>>
>> Ciao, Thorsten
>>
>> [1]
>> https://lore.kernel.org/all/CAHk-=wis_qQy4oDNynNKi5b7Qhosmxtoj1jxo5wmB6SRUwQUBQ@mail.gmail.com/
>>
>>> I tested the revert with Linux 7.2.12 from debian unstable, not
>>> next
>>> or drm trees, mainly because it was easier with debian test-patches
>>> script on that machine.
>>>
>>> Signed-off-by: Marek Vasut <marex@nabladev.com>
>>> ---
>>> Cc: Danilo Krummrich <dakr@kernel.org>
>>> Cc: David Airlie <airlied@gmail.com>
>>> Cc: Li Chen <me@linux.beauty>
>>> Cc: Lyude Paul <lyude@redhat.com>
>>> Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
>>> Cc: Maxime Ripard <mripard@kernel.org>
>>> Cc: Ole Carlsen <ole.carlsen@tutamail.com>
>>> Cc: Simona Vetter <simona@ffwll.ch>
>>> Cc: Thomas Zimmermann <tzimmermann@suse.de>
>>> Cc: Uwe Kleine-König <ukleinek@debian.org>
>>> Cc: dri-devel@lists.freedesktop.org
>>> Cc: linux-kernel@vger.kernel.org
>>> Cc: nouveau@lists.freedesktop.org
>>> ---
>>> NOTE: Maybe the revert is not the ideal solution, but it does fix
>>> my
>>>       problem, and I think being able to shut computer down is a
>>> good
>>>       functionality to have.
>>> ---
>>>  drivers/gpu/drm/nouveau/nouveau_drm.c | 32 -----------------------
>>> ----
>>>  1 file changed, 32 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
>>> b/drivers/gpu/drm/nouveau/nouveau_drm.c
>>> index 5e1336615cf6d..36c74f9edaa83 100644
>>> --- a/drivers/gpu/drm/nouveau/nouveau_drm.c
>>> +++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
>>> @@ -1090,37 +1090,6 @@ nouveau_pmops_resume(struct device *dev)
>>>  	return ret;
>>>  }
>>>  
>>> -static void
>>> -nouveau_drm_shutdown(struct pci_dev *pdev)
>>> -{
>>> -	struct nouveau_drm *drm = pci_get_drvdata(pdev);
>>> -	int ret;
>>> -
>>> -	if (!drm)
>>> -		return;
>>> -
>>> -	if (drm->dev->switch_power_state == DRM_SWITCH_POWER_OFF
>>> ||
>>> -	    drm->dev->switch_power_state ==
>>> DRM_SWITCH_POWER_DYNAMIC_OFF)
>>> -		return;
>>> -
>>> -	ret = nouveau_do_suspend(drm, false);
>>> -	if (ret)
>>> -		NV_ERROR(drm, "shutdown suspend failed with:
>>> %d\n", ret);
>>> -
>>> -	pci_save_state(pdev);
>>> -	pci_disable_device(pdev);
>>> -	pci_set_power_state(pdev, PCI_D3hot);
>>> -	/*
>>> -	 *  This is just to give the pci power transition time to
>>> settle
>>> -	 *  before an immediate kexec jump. it’s mirroring the
>>> existing
>>> -	 *  nouveau_pmops_suspend() behavior, which already does
>>> -	 *  udelay(200) right after pci_set_power_state(...,
>>> pci_d3hot). In
>>> -	 *  ->shutdown() we’re allowed to sleep, so I used
>>> usleep_range()
>>> -	 *  instead of a busy-wait udelay().
>>> -	 */
>>> -	usleep_range(200, 400);
>>> -}
>>> -
>>>  static int
>>>  nouveau_pmops_freeze(struct device *dev)
>>>  {
>>> @@ -1480,7 +1449,6 @@ nouveau_drm_pci_driver = {
>>>  	.id_table = nouveau_drm_pci_table,
>>>  	.probe = nouveau_drm_probe,
>>>  	.remove = nouveau_drm_remove,
>>> -	.shutdown = nouveau_drm_shutdown,
>>>  	.driver.pm = &nouveau_pm_ops,
>>>  };
>>>  

