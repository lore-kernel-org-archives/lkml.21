Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639047;
	b=htWn88VahUgUDrZX6PweyPQiS4dj/73cZyTizuu6FxHGwgb7sLdbmstOTfXdyszBUD6X
	 tMvzqLdqU1i1XtlZGMQy3aQa73i0vE7RrrEk0YB0Z61N7eaMWcmlQvTlEFoPN+eylSnai
	 lvVFVvAEr10dmWdkoP9NFwM/TwYEb1EwXJDr8bOHBF3skO1q2o1J6He/rlvvsttdCycuI
	 vUucDq5mOkjl5a8TI2n08U8c2PiciZ22sEJtAtmpvMSObyZhm41I/HC7V7ZG67nlggWNJ
	 Qs1EnKKtc3mZIT6+1XSQksDDmFiNW4Y+lBxzrr0t3YZ/98jcJPVWWsyl1sCXVL0ZCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5GeawpLjpB4AMZ4i9zC8qcfRhApE4XLJr63joX5hfCk=;
	b=HFGpki8UzMrLaK9+QVAVte2wXHKzN0FyyvI/IMZGyNuYy09dZcqnb7bKM/rhBr78tqH6
	 J0Ll21iuIlJo8qho8KsM1yC/+Ewum6yoYr723q3s1tjGoDA4Gf9xXgLt/J/hjZw2pLeov
	 CG3ARQdc7h9dWxc+A91JgQH3wHngGb3q8D0IBoLZrLSiRKOKQLDvhdrAJstSjqAG64fu4
	 Ka0Gn6QkTHVbW41N2wwPkEsaYSBZMk6ERa79joX2v9k8KVIMvH2YDjIGhxGWPKq8F7zoM
	 NXzvvMrJ/ZWX50EQ9d8PM0Jl7jgclPb5zUk3KzKIovIYM72MnFc0irIArAZ0AlueXMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNGOwEm+;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC8C606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNGOwEm+
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so1383904eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639046; x=1797243846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5GeawpLjpB4AMZ4i9zC8qcfRhApE4XLJr63joX5hfCk=;
        b=KNGOwEm+lUi42UDaxRe9j/KkFnhkJrQqdNodMUnzw+Q6M9/7uAMibS9Tpmn9QCmESl
         ZasyXfFmFv6QGXSTEyvfnFZxB5XG+JPFip/5zJxGyghhHF6Y80cw+oltfKkT38aRhyge
         5kohzjRNaqLY+9J/kj1XDV0dLjMiQHBWwP2Fm2MdlYNtzdhG+kJ4UU2TRkUAaGktTtMA
         06hHfKSozwOivZY8xuzp2MW49M0AB7mmgV+hG3yCJDYLzobnr5XQO2UeerNNl9zzEqz0
         ozEC158dhZabDggSZ6BTHUfq09RRE/lFxpNBNm8+cimeE/+eih9oKdRTBO+hjR+N2HGT
         rzrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639046; x=1797243846;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5GeawpLjpB4AMZ4i9zC8qcfRhApE4XLJr63joX5hfCk=;
        b=2JiOwOiv/susPdzzzCIVZexe3xtOJPkTadEzSHE9YeBGg3ERZS2/eGm4oV855W4hg4
         xmdfnPsHb1tnngXc6MMc976+wqYbj/7bjf6/yz1XF6bUm56zvre+NHAi/THEPjHUf1fA
         1CCiiRC0y9ck5BdyfsKJ1KX+Gj7gAhLvrsXB+F15q8gZowcD7UUvR3KR2EaAKHzcaCZP
         PIhdZ22oWOsMi3zQHe1yPHoNzAMYT4YjuXyMWw9ywB7cdafRhtsVOdj3N5aHKwWPLXav
         ICP5jzosMgyjmAhYNBHtV5jzdLzPTMgu2ygDdRddjPf5ThUub0OWHWEOGxgZGD9zfbUv
         5vRA==
X-Forwarded-Encrypted: i=1; AL+hErGEsn+NzpCXOCcKFfY9hIwFtHCrqyHEYonnPjcz/jFY7Ss/YIgI9c9/rlYFXIkSgEfHLLcblYkSCRW1pL8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hIFS5iyn2nmwroH7zxDC/8mSxUImtGKlIYcoe6XvsUe0pQ8YO
	GwLO4DPTgUXC/1Kle9tYlQPzNxvyMCFVhVkSQWjlS554tRrtvziynfhp
X-Gm-Gg: AZFdTZeOPMMhjWCHNMvFBeDjt95mXwepyrJIv9s/3qNXXZNKGnR22bA1f3NE9Sa/kdQ
	8H/qRTSBjK5ae3W8F/OLV3u6sTdezI6zAsbxW+D+F0FSkCISCq1KXdDYI5MZBbQMuP7JUMmBfVQ
	QTxV+jR3lD9M0IpIzkW1UTL5EVJ+UIDrzdxQZtfS0exxLbOnMMs7hVfHEdG4aRG/e6gd0hz4ZYn
	yEvEqwZEfY4VuO7tsuU3bgqIb1RYUT01DSX5gXVfHPK0WYEXjC8MSr9U0d1yIqrj5ctccEz4hjw
	vXwe3Q8x5VHkEF8oAGbwq8msK2oo/QeQ2J4M0IKshP6bz0LH8EH+POCXQRcPhg14hAV9aa5dLmC
	v0UuDgoTKtIPjUfx1qYrQ4iTPD227jfZOrJQjQUFqIX7SjgFUIg5w8RD+vvcxzn4oasSvs/+MzL
	Ul8uP284zaSiOJj9eyoQcJUMEUL8FYrWcQ1+UYxoaSyz0Mt3zNwNUNc+DWy+SknNBLPIRoHMe7I
	8WsVxnl4MxRVTO9AHBTtmdGKaYjXyJ9vmAKl9SHlNdyD/WAYYN3RZSXeMQDOU/fKH/hfsxZgJcH
	u4WBodoIo5k6ASZMGov84nPWobh/KZkxHz2OeoZQF1SgK05RnP1T4H7ba1CaD1JSl83T0trIAZ8
	DFDvZbqBVJ37XZav00mvewdMDrI94QQ==
X-Received: by 2002:a05:693c:41ce:20b0:386:a3fe:44f3 with SMTP id 5a478bee46e88-38751fe4bc4mr11221621eec.4.1796639045444;
        Mon, 07 Dec 2026 02:24:05 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm46873157eec.0.2026.12.07.02.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:24:05 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] riscv: misaligned: Do not decode cm.push as c.fsdsp without Zcd
Date: Mon,  7 Dec 2026 10:24:01 +0000
Message-ID: <20261207102401.3998595-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <69e7d0d7-d0c3-433d-bebb-c82eefdbfe38@linux.dev>
References: <69e7d0d7-d0c3-433d-bebb-c82eefdbfe38@linux.dev>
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

Hi Clément,

Thanks for looking at it again.

Right, Zcmp and Zcmt are not exposed today, and I do not know of a
Linux-capable core with Zcmp. This patch does not depend on that,
though. c.fsdsp is a Zcd instruction, and the emulator should not
emulate it on a hart without Zcd, whatever else the encoding means
there. On such a hart the encoding can only reach the emulator as a
misaligned store if it is a Zcmp cm.push, and today that silently
corrupts the stack instead of sending SIGBUS. RISCV_ISA_EXT_ZCD is
already detected, so the check needs nothing new.

If you would like Zcmp and Zcmt described properly, I can send a
separate series that adds them to cpufeature.c with validate callbacks
(both need Zca and are incompatible with Zcd), exposes them through
hwprobe, and lets the selftest use that instead of probing the
instruction. Would that be useful, or would you rather keep Zcmp out
of Linux?

Thanks,
Zihui
