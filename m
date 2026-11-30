Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054497;
	b=qO++JaCoBAohbToMD0PRZwgzjsfWufozrt8Mm+aUcovwrMFqKhit2FWPrCE9a59l+Cs9
	 688n053gZ5WdXuy46fxQagbRqxXVE2CZrOXbkkHk/4In7KqfkmoCc9t1s4e8VyrRORnRB
	 KY/rpzphYoGelO6XqaPaoXbzFV+UcYJ4Q9u/XskkItZImZxu1MhWho8QQIn0edvq1KakF
	 7PWabQZL6RSdGr/nILMdBLNcw/auid+J9Zaz12S9rS6GZ8YQJ+uPHtrZJEAAGusstHm+n
	 3L59eHCHb8Y7y2z27lb2Am6Ghlf7XtXg3pE7l6rpofIdV8KRqyJ69PHLAaphAOAjq5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xgQpL2+rpEXCN4fEPVC5bVZMktcK6r7HiYC3nx1IXac=;
	b=dWN4ju50Pxtof5aONLxyTR05DM7WROi2CDrPFj0H9i5jglzuk+twFclQ6AEpUhtGL7l9
	 RdXb8WlIkxOo4ttYapG95fiR9l/cxKDXrBxBYb77qaxPgvwoEYCaRCoVd0OeFRf9Fn1mZ
	 guqV9Cvz5YJuEfBHgTE1gnYfBfVpgByxOtjAAxnQc3jwUZElFZCMq6UVaHKbajTy7PrXX
	 JvuWLcN25xA0cI9pTTLsPPBGWyUpOaG0tneyTytgiIr0OJg8GdP6kpNP3JWIMqczkO8bL
	 Aq4/KmdCmjLiKvCLVLUyU5ZGjwVXmwxUa6qKMKLKVHuYmMSfJI2DWugMCQrK9CdmhfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yf4oqJlj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5750D606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5750D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yf4oqJlj
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67c0ffaae1dso9635587d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:01:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054496; cv=none;
        d=google.com; s=arc-20260327;
        b=YQn/O060oSMV30CMLnr3NJ4OjmmuM2Vb1EPtcNszcy91Uxt8GaGvkNdXyWhhd2eua2
         H1jL284/t/lYDostvjIRwVEsUFt4OHZ/5xUoAmM6fv55HBLi0a8DVjMWwLszvJjRmcoX
         f7LdKiQW3Tdm/QS449OUMGPVrDRhBk6TJMZc77LcBrUuyYEZghiHJehGvbQG5PcCVi0N
         J63PpDQKpINwVdSh2rzlEVfzCA/tpMp6+ZvXVK+laCHk/LAbGo5dGY7tlMOLCn1zJhFG
         5fXwPqQD/mFrj7WY+zcEcjpdMkfM/dO4JAyyCafeew2NouTQbhyhNa79WA2q3N8xD4Yq
         kNiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xgQpL2+rpEXCN4fEPVC5bVZMktcK6r7HiYC3nx1IXac=;
        fh=3TThrOiPbPz8/pkIdNZndkgx+1hdiKrXwfQy64O0k48=;
        b=BbANlljmbavMvp0O5fXftpsHAqZM9WzIAOYWW2zTx0RcOS4LBgpreNCWsfCLRvxRoX
         kyR+ftFy5rn/SxE+pKpr+Hlb9EXkIfv2WnI6mwD54HmMI4WqvyuzgowdM45xqtdchqvs
         ZJnLddbCUS4NUP5ltjJiKjtCNAwfLHWn45fbpnNEVq2a2PqtvIcwETJeDsRgWujOTULj
         ZWpbxLDoOsiH5O4AziQhso+6Jz+ajcQAljUxjqXh4O39x7wjUfF/FBnVCSdqB3Yyrnjk
         Qdl6bpjoqRjd+iXa+sFTDAjSpdr19+Z2xvS0gMPGTmQC//8wHh03/D55qP18AvK9udOx
         bgJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054496; x=1796659296; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgQpL2+rpEXCN4fEPVC5bVZMktcK6r7HiYC3nx1IXac=;
        b=yf4oqJljem/s/qXDqS7M3KDivSe+mPdkusZtfqTXyAsFLcLOkmwHHjOr/heMnJlotO
         f2Fqw0w+Iez6d6ih+T9eMbC54UL35CLo3teUBwQ+D8aHAusPjhJ9O0HJBnP0IHJh0slZ
         dQO6BZ0KICzKGShsFmxVK9U/9+ypUcspyoP5pkJxhEBkH2EVl2g4d2J4HNETtPMrVROI
         +/Za1Ii3MyFSFy35QyGczOtozxfvDt9BVkF7QvL6S/UsZb1ypnA1V3dVEimZOq6LYRos
         wJfBIAmv850nn0qPI6k8g8w42ZsypwjPJPv4LSXSeQX34bximj1tJaP6RMIilDm8G7em
         xazQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054496; x=1796659296;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgQpL2+rpEXCN4fEPVC5bVZMktcK6r7HiYC3nx1IXac=;
        b=X2tOYNYCXcq+LZvn1mYdUQz9BeAkRMdw38OvKIXPyGXGmrm7VsyUJ/Hh57O73Etsn+
         D9tU1r0f35wFmAXso3gJsAnVg/778MiBj8H3gushFugA1jwFB2Ap4SFNHaXK4+ixzUrE
         vwDcc50PJnvAs7tqVObT7vn47+JZ4+3MzB4mAAbI0jtDeCIrZV1m1ZMqmWh3pHJFZo8B
         /3Cf4y/aGcmdMfC5GIP/xNDTYlBgnNzL47QeRJhe6GhFbLqnnEh4aA5f7y2DBwyibAav
         mvhCa+SLiSAYom/ZnH0t2LEbLEr2apvQIUlQ6g62lNDyzgY81ckjho3SbmbhlXLNb0Oj
         qUDw==
X-Forwarded-Encrypted: i=1; AL+hErEYPm0LMD5cc1i7hwvoUpEaPDGSok0KOgmOx2khL0ijSg4Cs+X+NEZgAIg/pr1KBbieY7nfC2MEWh7WKMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/agfqmIRXGs1xNJLND4ChN3Jwyzou2v8znee3Cc7Genb5WwYTx
	dYih4MU2wJ/3lswTxCHBjFC49JZVDTc5zUovpTiEnxCdSIbZC7pwOX4lAY/fHlpg5JU7od3/ymq
	MDXJYNhmFsyb6Wi7qQTI1gCpb2sGYEg==
X-Gm-Gg: AZFdTZcC+SB6rFJI5a+qHv5dlUKbKPSTMD1qw0wkCs8i/HmhI00MlO54QzlIZWNjgYR
	aUdGDuuVgPx6lwbTJAZdZVSOr+cr8w1G+MDh1VmhX8a1uEkeNeIqUMZl8a1APu1tiFwC76uz+6m
	EGXefiFkB01dGZVRzH+OBAM5RK5b7P3HHJh0e5PfIZ2lf2ERzjlVzfvaCn4SSREIkSwzZ+oTGEv
	RPo/JQewXJ14U/I60+uRAeFCsFmryuJyc7XvYXwGKHsHyzXhC649MyJT0nxRhKqnYNR86DYAoBV
	oV6BZ5hbNW4844lFfO52sIytUfQAOLtfq89+7Wp+IwStDW8pX8mt2nDT+8Ashb6cm6fnsNR2GT6
	qdEZ7/ImRPTU01gdaf64K1Lyd32prt7d8NA==
X-Received: by 2002:a05:690e:450e:10b0:67c:744:f66e with SMTP id
 956f58d0204a3-67df44077acmr7868173d50.9.1796054493929; Mon, 30 Nov 2026
 08:01:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129134257.2722047-1-montrealtango@gmail.com> <179604633086.3146.5693012654455711524@kernel.org>
In-Reply-To: <179604633086.3146.5693012654455711524@kernel.org>
From: Vlad Banea <montrealtango@gmail.com>
Date: Mon, 30 Nov 2026 11:01:21 -0500
X-Gm-Features: Aa3M54rUloNA-rvZoyaZNIuLLq1RLDU4V1lfBd9gUf0Aw7FMUnu5LudFvhXqHc8
Message-ID: <CAODTFJS7tA6YM-Kz1hnT-KJzUp5JGSgXZsApM2emATFPzE9WRw@mail.gmail.com>
Subject: Re: [PATCH net v2] r8169: recheck the TX descriptor after a
 vector-map interrupt
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, javen_xu@realsil.com.cn, 
	nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [Medium] The fix may not close the TX stall it targets.

You're right that the read is not guaranteed by PCIe ordering alone, and
I cheecked: with the burst test that shows the stall (19 TX timeouts
in 31 bursts without the fix):

  register read (IMR_CLEAR, ISR_VEC_MAP_REG or ChipCmd): 0 in 217 bursts
  udelay(5) instead of the read:                         1 in 155 bursts

So the effect is probably timing, and the read has not failed in testing,
but the numbers do not actually prove that it orders the write-back.

A fallback that keeps NAPI polling while the descriptor looks owned does
not work well: at line rate the second look finds a descriptor still in
flight in most TX polls, so it would busy-poll under load.

The robust fix is to stop relying on the write-back. The RTL8125 has a
"TX no-close" mode (TxConfig bit 6) in which the chip reports completion
through a hardware pointer register (HW_CLO_PTR0, 0x2802) and the driver
never checks DescOwn. An experimental patch for the RTL8125B gave 0 TX
timeouts in 93 bursts and passes my other tests. Since vector-map mode is
only enabled on the RTL8125B by my RSS series, I would propose no-close
for net-next together with it, and keep this patch as the minimal fix
for net.

Javen, does the RTL8127A support the same mode in vector-map operation,
and would Realtek prefer it there too? I have no RTL8127A to test.

Vlad
