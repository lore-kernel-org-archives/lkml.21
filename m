Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798800670;
	b=4oh3JNNH8V2u4/V+/vyBnX9Le7RhebKXAjrtN0ZSZAApQ62tRhgMCtRTdXdDUOuOMh4P
	 ncxy3qpzleemzU/UF6z33iw6swnfZdJv1CXMHcKQo2OsgzTzgRgrovXvOLw4keE+8HKJz
	 5CuYEF0jVptc+9aQWH6WCPzUDzNEAAwHzPR0Uqi7hsFPqY21y7MDU06p+lktUWe7ecRdS
	 yS1uVyK4QTPcJy3TfagZACVneVd8fDN1WzIjFlU53p+omd1KVCxFUpTP/ozEulfcRccoL
	 ZeK3vFzPt9NDk8NDe1c/r3cWGml4vCc92V6PmO2rFxu+2sclAZKH+byaRUA5SfJaU/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=NvJFH9exeEpld+A/gDc+c5zifsQbOw/CxOWAvwGAVmA=;
	b=244r11xUZN+Aw9HDfOTXeoVATkdzPwZ7VpeUcDNii0Hq8skwaIOlJlcewzv8vzI1YRPP
	 vUfHEZA2oFaKIAC3rOF77SmtGJMJDwXOtCDGbaWB5O76wkYkDqAG+cEWRDdXskwyDOdJn
	 7joH4nb8bfcQ79CxeLdwSF7oDBNofKPo8dfIm/kpabDgQwmXGr5XHQLnhTpNlAVH60ZiM
	 2b5gYWa/7Rtf3No2IT+/X228duprWU9dTes8aETiHiNF5Gx4p21F2ZDwQjzpLVyGggLWr
	 vyvpXQ1qTT/vt200NvIJzl4YtqxZphDl7mPvszr+MxJps4J+WSJxeDQIxByBuEs6Kjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s1dmD/ID";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413AE606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413AE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1dmD/ID
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8688eee9e57so602057a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 02:51:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798800669; cv=none;
        d=google.com; s=arc-20260327;
        b=h+v85R2j+SpUybvp1X0SAV8aeQPQbI0ZvwrtCSE1hOzLOYbA0nkE+eJgvfEEqoOI+t
         RKCTr+R85M/tl/ZLPGoB6ZjnIJRKUx/YV9+loB9FzIfSJg6Br3ewgE90LzJbOtUcEEGQ
         rfYKkJEtF7bDY5znRk1R6jKw0ypUR7U+BscsuWVkPUqnmOuBZc+W2CAEMTrpqILvzdG4
         ffozWh2tkqLBE3IU4/8cHOC9giW7LfX5QhPkBzzLV2X7Tm8aTSVI4SyxeOLLlfGdGzw5
         ntxSjf3yDeKhT0DPXYSFac/Leoj7sn+h1DuEeBz+5W8bYG99j7sNrgEFl+jCG9J3C0xO
         /Yzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=NvJFH9exeEpld+A/gDc+c5zifsQbOw/CxOWAvwGAVmA=;
        fh=CLLYSzwsKVIMmRgMXb/eyVClwHpCex+wUasn8UsNwr0=;
        b=k5ytUWG2FzdQhBP+JX//lyvqlWhSFXgVQLNL3dgVnXLwF5p9aoZBOhVrKY87rcwWeF
         UQ5Hg2XEHsGnT2BHJMEOX2qGYsjiOepstLnHAzqIrSp8zI6E9em3piLJvB7+VOJRnOc9
         US+Uu26rQpT0CHf6pPhaFrtybZmMfskxt88iCfTQo2Ykl2r8UtxVpkv00HTWf3kpeio+
         NPveP90rWzp/3UGMwd2wttT/sNK2CUocz/LWw5XoXkP2LvdrqOl2l4dHVKvU/3zf8m0S
         ZHeqE9OPR/7v5oSGotgx6wMMQJVUyGdjHShjM/mT+2REq+lCGp1buXkcOBTuC/yegdUo
         /nwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798800669; x=1799405469; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NvJFH9exeEpld+A/gDc+c5zifsQbOw/CxOWAvwGAVmA=;
        b=s1dmD/IDxn3KD4ETslaxlGeBEFhzK5ZzkhSXkLI3w7ajUsqnS+UMaEgvQL0plt6g1G
         ETBaU0eCTQfkWva+zDmCO7+m0EZo9cE1DkNvfiJHfRAdx6Ex3kJS4WtQLrkUuG0LH2bo
         +q8y+E/p00ZCBAKbGKeWg5gjrBksFxmQ8VtsiBF7wapSyulsvnfcS0K+z4NdyD3YqnXP
         OfCqXfrcEABuPlr5Z9UQl8vku5lAwXqBEc9owvWmLJGymKLTR5Mohe+Wf6GaBa1bZNQ6
         wDctv2NYwCicZnIjTRzJID8lAd2BapptPrmYipKFp7BddQzzHPqwAY/7pD7+GQxvO422
         Vw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798800669; x=1799405469;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NvJFH9exeEpld+A/gDc+c5zifsQbOw/CxOWAvwGAVmA=;
        b=a+olfc+KFaL4gmE+oSeSuE5znsW5QxfEYg8cBA2rBxPJdIUTGLpO6xn+56Q7FiiWi6
         Ja/8RLaoojw1F68KnkRG4d5ZwH0xWSlduGgt7lF6uYRxwf6um/o0y+Oc2iX7K/D54E4p
         DLawoeFuNCK23oipERrSZ8f0Nt3ongy1T5aRVAEVs9Twxw0lJxXSjYu+/fbyr7A57IZO
         AVxaE1gdOxTa42FAksSldeDkq3Ya2whCU9o8HElRT6k6zB9MeIUfdPlFZ4AvNqVuldqR
         /neBw8DTKHKAkiQ+CtAbhkdODIDw9+nnjtPE357frUTGkakXC4AbCv5XuY2ejx04d43X
         yV8w==
X-Forwarded-Encrypted: i=1; AL+hErFnrlAvfLcUgAgHTxAQ8Z87o6s4+EVQWTGl0V9QM9H/P0zCeNDX97vcV1XXjifO91kRqXlsFQajbGag4MY=@vger.kernel.org
X-Gm-Message-State: AB4q+uESzsiNqn5BzwV3p8/5KwJ3EBYvatQ2WJdqkVL+cMwlLGFJja89
	jFGQOUDxDt/jWshgYxJ97xt25o95N2huI/Sh9N46dg1REfdKGcA0WxhUWy4FJ9FnFnnwX+LtACy
	sudH7ocRF+XuRQyAlPIldhgJ/j7g8otU=
X-Gm-Gg: AZFdTZf3ngXiO9eEkS7yo+kpbmLixIbtEPuhoH31UxMpm7zE6CNoiJwHbwYE/hf1THd
	MWDSbP2Ej5DvSZCHBHrk8pM9LaYRJXso2QU1Y0jdrgC+BxsNXQ6n5NtAHD8Xi626F5i/wEuQwvc
	wyzwGMKuFl/rryelgBXAE5b7Nq5tqUAB9gcOh08OEBK+Psjo/YSnG2dI9zRRETVDbApCd3QWeR+
	c6Avfj0agzdtLfvXFM1n/bZC4+IAjQ7Ufl2jxpVZ6Ee3p7qXGtmAAKzrJxdoAiom5sONRWQwvy7
	TO2TTTLE205uBNHV/DwPeTpSxFm/tWl/qQBJplmz08bygS0FI6qlYNC0L5rUA3DGYOnN+zhS0m1
	val2Ho3aPpWQTU8V2TX8SnBczurzf1poWYlCDFL7SLSgPRrwUy+Nys+XvbBFyQhj2MsVohI+HF4
	tm0d6+Agx3dxm9baDbWck=
X-Received: by 2002:a05:6820:3383:20b0:72b:2fc8:135f with SMTP id
 006d021491bc7-73ac40f79a1mr17462747eaf.28.1798800669175; Fri, 01 Jan 2027
 02:51:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Marcus Lous <picasothedealer.com@gmail.com>
Date: Fri, 1 Jan 2027 13:50:58 +0300
X-Gm-Features: Aa3M54qq8UKawBUIy88pTC0ZL2MhFVsW_DKzDmSYZ81gGQwcNDiROyWDOvxpFYM
Message-ID: <CANqvuYEZBCX6zQ7E1b8-egdx4epUd+H5MsZWoaADSDecVAe2ig@mail.gmail.com>
Subject: Re: [syzbot] [dm?] WARNING in mod_delayed_work_on (3)
To: syzbot+bac178fcfc683634f829@syzkaller.appspotmail.com, 
	syzkaller-bugs@googlegroups.com, dm-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

This looks fixed in mainline by commit 414d5e62cc15.

I tested it in a VM (x86_64) with these commands:

  dmsetup create t --table "0 8 zero"
  dmsetup load t --table "0 8 multipath 0 0 0 0"
  dmsetup resume t
  dmsetup remove t

v7.4, without the fix: the load succeeds and I get the same three
workqueue warnings as in the report.

f69035c81d74, with the fix: the load is rejected with "can't change
device type (old=1 vs new=2) after initial table load" and there are
no warnings.

#syz fix: dm table: don't inherit live table's type for request-based tables

Thanks,
Kirubel Yonas
