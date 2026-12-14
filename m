Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287344;
	b=yjqVizg7VaFx3xy0OdjH+FZ7rwKkcuZQSOZc5gPXQxKcMDOeb0vV5Gyz8TB0pXZTbP7f
	 hZu77VvwNXSyMuSsogZ4JTD1cQMZ7Fm6Q2LbaFsXrdY8HCtjeQcW62d+Pcp0lPE4Z+q1+
	 aJN+KdJjNSBokUakJdo8SMHCmruW2rdnpgjQTvw7oeZ8NGVJnEn6KqSlSPPjzbsRONW5S
	 BWTNXx2M7IrQD/Mue1OdfxdBb1jL3uwGOFAf7S8bvvGqDQY/c5ha+1/95fHsU9nLGRGur
	 uIHpLubwNN4zB1uePkOyOfdPPAsfCamB+Cpl8x+2J3QPcctbcSzlSM+g+zEVPNx029g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oylYQk4d8oPcZ/1ZWQR7gRL8ytD/j0I3u0nfsoPh/j0=;
	b=vGWxxlzhneYck2EsZOy/iZz8RRpu/LCESS5QOVct51x+H2fmwcZXE6J5N/73PoZmwMes
	 yY/DnnDlmWL2tZptXobkXGLZWW5ndByW7ICeBAzcM1T0Q54OenbxFYLeEohwfcFzED+PY
	 fqFWdmMMB2vFUB4JD8GT8OKf7QMH6pEP7IlaKpCCFykeU25G/So6eRv3ViR2HWs6D6sof
	 X0BlQcmUZTRVNEQTUBDhWQcVjV4Yf22HE7vyh9pLJFCOJO+e9N5d8ynXd5UxDtUauwijw
	 22a5oPttkAgvIEnXpdBcEl80eqsWTe8KxaGYlbGlxVwGzDPUDqv3KCdAYt97nyPcoqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ega6d31U;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2C2606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ega6d31U
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-847e2926d94so36570a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287343; x=1797892143; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oylYQk4d8oPcZ/1ZWQR7gRL8ytD/j0I3u0nfsoPh/j0=;
        b=ega6d31UX/AChbzrwv9C6Jo+/wutqvlfyHwAMf+LVvVqvmNklD9K7ArvudkCjz7pai
         iHje2xOp2PEFx46qNntgV3AEoQhVjW8sYZsi3Lynxwm9ZCNAGr07zBWhRiF56eWhGhp8
         yEFMR8tsa1Sx+GTyqgvKAqzYEZroUPYgwvkhr2Vr3MfHkJQJ0kSayLg4S2FY9UTqr5DV
         BR1MWKbISxfT8RkfzHGCTy/UtohCJIVnajmYt0mtZJRornpgzD93eXzSR9/5WmZspE8f
         C/HiJSM2FnT4woGl2PiVJCv/R5o6LvhlfqoHJK76xFJvQagFBQLhNzonOeQUM+xw9t2v
         oFjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287343; x=1797892143;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oylYQk4d8oPcZ/1ZWQR7gRL8ytD/j0I3u0nfsoPh/j0=;
        b=dwejMQWuauf8XUoXW5Puj7KonZPtSIQZtEpaawmo6jOqD2fQB1QufqqIA2ISbHA6n2
         zZHr/9mX+VUND/y831kaQLdyKJQkanM5W1dj051sF1AfHmoNK6D8PFFdIMywW7HcDPNC
         WXEhKu2yXwJ/Dg2TBFMP8WS1CShQOTsqGoOUadpYkTvEfcRWatLz+nJGJwzD6qE4tRu8
         7Lip7oPagGJBQtbJb86rAA8e0cDwAB3Ws/iwjQJKMXq74QjU65FvKVpGU4+Jiw+YohR8
         zXS7lezNPjD2+l5DVQ6MwWPddoJ6nLu6sSvpRnw9+ze4F2ytrKIGL2J8oHtPXvBahmFp
         8JaQ==
X-Forwarded-Encrypted: i=1; AL+hErFhLw5UCe+TvfMgXUDUG1c4g2IxR3DNjrP+DLFnPxkFXWa37HuVTI3sRBIl3pXFfrQnufL1/GeS9z4qXSw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Qathu/qdZZeWLfX/a5WBqNVNbW+uuAcRpdzCm4NaHrl+PMLYi
	6KtPRB6WmCu4VjXSQGVyisrAVPNP9oVbD7TU8RtdD+4pV+Ll/98qmql3I45DjRx6SgpNBod9ZFR
	bRw==
X-Received: from otjr2-n1.prod.google.com ([2002:a05:6830:a202:10b0:822:27c6:efa8])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:b14:b0:864:3d56:9f4c
 with SMTP id 46e09a7af769-8657412d140mr281823a34.1.1797287343120; Mon, 14 Dec
 2026 14:29:03 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:00 +0000
In-Reply-To: <20261125210038.1277960-1-elkin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125210038.1277960-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222900.2478372-1-elkin@google.com>
Subject: Re: [PATCH wireless 0/3] wifi: mwifiex: fix UAF and ext scan TLV
 bounds checks
From: Elkin Cruz <elkin@google.com>
To: Brian Norris <briannorris@chromium.org>
Cc: Francesco Dolcini <francesco@dolcini.it>, Johannes Berg <johannes@sipsolutions.net>, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Brian, Francesco, Johannes,

Friendly ping on this 3-patch series from two weeks ago in case it
slipped off the radar. Please let me know if any changes or a rebase
are needed.

Thanks,
Elkin
