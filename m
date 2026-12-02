Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.195
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796198327;
	b=Tbtum331S2oanSPAfe8B11QUTrOTrN1M+3x22wyG9S/5chM6pjCtIr/CaFRlt2YBbhd4
	 05Ji2kqHRjP8Z7e9QjdiLzWt4V5G1jMSHZt88u65EQ4ozldvodrQCbhBXBo/dPaFr2B74
	 2fl3qm8jegxUc1Hlb3m9TYp8VA2ocC/na+KDFjSoy6P6xwkvRYqu6XHbqYUsvcyC6MhCe
	 wvxVzmIpTw/iUnMRgUNSxVY7mZqq+GOmT+FMsjrap12ci8A/P/cUGTBjHwzKlRLnvTXkS
	 jz2DvxY9VE3QWLINU2ocqnTv6DIHo4NiOLK3SdzeZRyW8dvyNAgfPR6rYAMVMGhH7dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=uoqnkiWmnP4J5QEQX9xf4DTzT3xrk2cKPKpxkzH3uW4=;
	b=yE+HAsfAyyuuhN5GyoxlZYHr6RRFqfycD0yFfVLBwzqgj+TBTN1kv7a7DtBGVJWvN2Rn
	 utYZY3NhTUr3h7ffiEvL07lfZXJqdXx7bOqUXxsjvJu6fEsPaFiaWYYj52Ya43UIQq4UI
	 qsPFUsgQeB0LlbmuENKvpE7OlhNJzy83Kt4z4Up+MeaR9iGZp5CiMpFfXYktvbokOdL0Q
	 j43ZOvsJ8L/74JeQMN2zp5TXnfzff7DM7jiMVkfecVLyckjUVw5gUb9WDJBL0tsg7EAJ0
	 DNR+tmOPjPrPMlnDcbJSoT1H4LnRLgazsj/T9AToMvl2+Bd95Y895hf1yXjcxC9N4mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewL0D7v+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.195
Received: from mail-qk2-f3.google.com (mail-qk2-f3.google.com [74.125.230.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FB8606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewL0D7v+
Received: by mail-qk2-f3.google.com with SMTP id d75a77b69052e-536403312b1so59344981cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:58:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796198325; cv=none;
        d=google.com; s=arc-20260327;
        b=kmTtYY9w0pFG9xWjAo2SxqaBf2GqqByyyXw9qDz1CNl20ELAnlXtmKz4RosXk9FUeQ
         CIKx9nn12oYeaPDiyN2Un+9Fh09aL1SSjUIVDQL+LFEE9MjAALsNDAGtcPyFeVxxwrUU
         vOA9R56X5XUeVDxnrkgcJ4tpog9RwSjEg5fvb6Ka5bchkjMnQ4fOvU57tMDOgvUAQ5Zq
         XLkKybZljZystp/OpMlmEp2vxYTLkHss/x/Id6C6BAaZhu4lc5oPQdQ3Yp5NtLVRykf/
         t1h2PCWdMxX4/jMC0u+7ovaOKE+CdW+9cRR96IBypaEUCN6gxdUq64Lyn7zYAh1H9JuZ
         zloA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uoqnkiWmnP4J5QEQX9xf4DTzT3xrk2cKPKpxkzH3uW4=;
        fh=V9AeBafJgTW96HdC48wsxGAfd7Fe9P2uAL8tLCjpUN4=;
        b=Csg16C6COeNs8HvmP1/Zdnr5WsLS8QMACoi1ubnGktkLD+Y4YKA3FxPoemNZEBwb6T
         Olt67/PmeVZjzLTPhdhCl0GcSaRdiqFTy6MP3LkdN9bxSJgYEPf3ivOnOJGJf5X6eIiu
         jwt5+m8/StGy3leHYe/7IYMF4PuJ8rpV81diRMCRYn8C9Ek7V7DbE9+QCAlm1yzImiR5
         ciFGpqPgghEDx7zsk8WXSWpwc4ErErIFioZotmhIsRdU11KwkFgwvEHpacO+8NezCoOw
         82fHeLF7LL12ou7bwuiqqC86IFAcfP9Cq/a0ZdJAEHm4O00CoYmhAPoqLsucZ0gkxWAZ
         3iEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796198325; x=1796803125; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uoqnkiWmnP4J5QEQX9xf4DTzT3xrk2cKPKpxkzH3uW4=;
        b=ewL0D7v+GvgsuaB5EYJxUCyuqwOg0MEQQ+4b+Njib1ely3KmnQG3LFm+Cuyj71Fzy6
         s0WzQ1AezDuKxhNuvJb0uz2JvLpkVKovfabxbGDbGtr6QEvr+EbHGQzQHDwSSVGMQ4uZ
         6IbIA9ehkE+YjSXNvciNnrjZDn4VqPLwCAZvhQpqZyUcfcMnBBvi5et6X6cZrytqC5xu
         o9yzNvDhMaWSbtc3hvjFCJNEOcJWe4K8UK+c01p2TOsP99MD0zI2KxCOknqmALLrwVf7
         GByp4eVtLIK2OTHGFwL9vbZSQM+V6zPaA+0WZ+rEFqtfn67l4iRZhivxLJ2cxgm9Y9Gs
         m8Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198325; x=1796803125;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoqnkiWmnP4J5QEQX9xf4DTzT3xrk2cKPKpxkzH3uW4=;
        b=aHVuGgj83vsbRnCLchqBpxOSQUhr4pbn/uHyrAt5GcksIc6TqoTRXDlJ1KiTQnACRH
         ZRItYlP+yx4Oh6SaKjWViiS+GSIUmN6ePOxxFlk+TuDFaesZQSNB9kDoeezPfcL4mYEW
         qDxUR6M5KWnSdfzyyyhJ1GKrRyQYuPw30Nr7qy3cJrL8jdRfZi/yr+H9A4IZu0CUgrli
         CE4kEXaounRQPrI9T8VGm2zGoTzMXkKLx6UZuHeVFKxFQv8mXn/1pv6bEiP+F5uXuib9
         +FlFRblCTdc7k8rG+syvnObaEyFEeLIDYDyUmAtKDrV4qqaQtDpIPi7sO9sKYI5PhliZ
         ksXw==
X-Gm-Message-State: APuU4Z+RaYQnai0+klzC3w9Ve9V2ZsW1b2dZzV9mEiY0umIAPifGCMod
	KW0qA6vXRQiJ882Abm+3q6UZNTpEUAeNJAXyufWc5he2pvtVRRg/nraxyuc+ZfB9vjsxa3M/jXX
	yE7eupdNQuWya4hSKooPytQQqNLftGd9amQEi7ic=
X-Gm-Gg: AZFdTZdhdg4pXuID/xCuUvHSA9/acn78OrKdLZVSCfztgv1PTTRuK1ZeZk0jgNLpYZi
	TjONZtBP7VU22toTmJSn0d35k/e1drpo1KVAwAjWUkHrrlMpMvjxGRaYJxcZoDcR1vaYYY+Pfnk
	bT/XWjRBLhxBWTZ2FtP3iFVv8trbKBCUKmry5aLnb6PZTlZEM1ZybGmEjE/9rYk2LxnXyFFp3RD
	SoVUBfkGtLU29/GXyK2jJLqKCHCe0rc0G7EbEH3SdRVl8OATsR5sI1MUFRwCfB9hqVz38diQM0d
	XogiAH2JpySX+JCVJoB8wym6Ba2wf9pH1USAFa/sTAnBojcBs+3qRaBnIXhQfW6ERYCuVl9xtxq
	Y4myNfksU9TxTebgpSU8NLJfoMiVad+QHbYkCAV1+hZBr9z5on0cCXNfLDGiSvA18dmatHMS5Q/
	dQARMuaT5pI4y9SZmgqCzs5nK+
X-Received: by 2002:a05:622a:34a:b0:516:ed02:c85d with SMTP id
 d75a77b69052e-55d7693862dmr759834171cf.3.1796198325527; Tue, 01 Dec 2026
 23:58:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Amit Choudhary <amitchoudhary0523@gmail.com>
Date: Wed, 2 Dec 2026 13:28:34 +0530
X-Gm-Features: Aa3M54oob5NMI65_eiff3t81vMU84_7Gkwg8gWEDbqDG2jKoaoIkNc2nm0TFxLI
Message-ID: <CAFf+5zhwywu_Yshf8OMXErpSgpReG3Uysc5tV7MMasUyd7CB_w@mail.gmail.com>
Subject: Some useful bash aliases (file .bash_aliases)
To: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

===========
.bash_aliases
===========

# Enable color support of ls, grep, and diff.
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || \
                            eval "$(dircolors -b)"
    alias l='ls --color=auto'
    alias ls='ls --color=auto'
    alias ll='ls -l'
    alias grep='grep --color=auto'
    alias diff='diff --color=auto'
fi

alias ls1='ls -1'

alias la='ls -A'
alias lsa='ls -A'
alias lla='ll -A'
alias llh='ll -h'
alias lltr='ll -tr'
alias lltrh='ll -trh'

alias grepl='grep -l'
alias grepn='grep -n'

alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'

alias vi='vim'

alias vimdiff='vimdiff +0'

alias sudo='sudo '

--------------------------------------------------------------------------------
