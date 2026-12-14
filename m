Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278351;
	b=umyCL/ZdMQspk+pacExkTjTqXE9xSK5G9Y91eHFx5YwduOzQhkbfmvr379x16awEb3kB
	 N8QUvRsJokMsR0OULme1eCgsdzlp3ZSEXpx9GbJRSGdjGdNakb0Ghs8cOxl5uJ/dFWYxA
	 RsIwdmjdAV3Uc6y50wPB3cNd/uENYjChHgegVGYqptiMuv8vG/2MssDJYSffP28zSNxAr
	 /Mv3/IMfFYLir5VQMEcfwETJQW2nZLWOv1+MQQiNRjZ0UHmmtKFSACyKWV8sc04Johy+x
	 cxTdusGEgZcUoyVFoq5kk3wPix8Zf1OGAR2HH6po3VzVHZmab6uG6RinmHAUxYxM7JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T0MKrBpucy0Ou2NrbYWb4Ugu8qjDq4+/afaXJWhg+G4=;
	b=VZhgeUq+g9pf3/ChLDBZfHEPlRZs+FEnS9fnaR5jsQ7D7AF1Mjl43M62eFdXSJ0X+JA/
	 Fi+lPVEq5tE32qyUDqkObaByGgBa9o993UjkUx1fesoODUo1Ysa3a2oWiaL05UVLXM7z1
	 rATowUPnfim6gOK8H4ya5UpAxAveQxlnG6hAdkgLLBKaCiXLOA/tIKrzGGeTPHu9sBL9s
	 IUB8QsqYMcUZlEKsiOxJ3BcpoUgLSvfWFH8PLaw2CLqA0JVvhAqb18QAJuSJYfvTZsCrx
	 JQrafTnJ5hjG91ec4JtcRKA5qIQMJOhSu4xhkfTQWonQthsa7YDdISyqtWd/iILAmRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2YPeKJY;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF81606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF81606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2YPeKJY
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92125687442so37070376d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278350; x=1797883150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T0MKrBpucy0Ou2NrbYWb4Ugu8qjDq4+/afaXJWhg+G4=;
        b=Z2YPeKJYQGNPaGBeErfM1j+oUI6MAS4P932NqK7xGUlJm/iwFn89bfdWAvbJkV0PE6
         DRGoSVq0qiVlULRDZXFLKId3+ZpPQFREl3yl0WjDEQuD6N0hfSOy6hseTxTl40e3rtS4
         /BTda/VdMy8GkIKwav8LhqJlGqmzL+8ICQovRTjyiT6RtlA9o5/90wmzFCNtFj34pEnm
         iJtuzXlNBQhgZmDrYcB63v1BQbZxpfZ0n+uVt6ieOUcqG9lfWqX27i8cn9eTao3sUUXP
         /Ism5ZmE6nHi5kEvcb8R2ciXbUskYofRrwSHzivTd1SxKMwxSGBBMaF2XdvI2hAwyDg2
         t8CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278350; x=1797883150;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0MKrBpucy0Ou2NrbYWb4Ugu8qjDq4+/afaXJWhg+G4=;
        b=xGXK886r3zn2B7dq5Z2HL2jTkh4mBrlL6Ni6EzzoAdNhUshIaOne1ZOgR/GvLbt2BD
         YR30rlL03M0hZEhVwOdV+GVrZIXesrtRMNOvXnja7Iqh5V98ySPl8VL2KD9tMLbg2ItT
         v98XY9PqwDfUWpRivQ8lQX4YqHJl4megC6KCe0VyXHxgmrGVnrjje/2WOeTm2Dvi8QDw
         de2DGOIyYtSZ2hNUYzMzPQGVCU3F+pGFqNM70w00adBdP2CGS6tuC8dYkeT/UQ+20Qq9
         gUHX5h+atQ1gVJ9g3KVZhNl3ESebdytS/OdmuoVreVE7YFowmcCUXPha9IMO4l1qYPFV
         wg6A==
X-Forwarded-Encrypted: i=1; AL+hErEQkOnl3hQE78jAtfg5tw+BPMJ/l1d/I47k589WaGb6C/IYWE1P2WoSnmkyp4co3X6Jgq4IQFczaqA1Axs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBXJyifGbMv+2d4LIEW/4YK7r036+Zyq268sWJuR5XDfbG0raz
	UUsEV1v1hYdscdyPInKNE8wW11EXpNLx20KZ5Aby3UiMrOONFyba7oIBS4F2pUMuDV0=
X-Gm-Gg: AZFdTZeRratVYkXeRCiBvsy6oSsbVwxjumZxgDK446g/sCx2uq54YQNDVjeHoYdGPc0
	Y2/vkmNEYVxEDbwFDF6I0rL8DiwH+jqT66ciw2WgK/6B9Todv3+1+Fk0zkIU82SQsUHW/Gy+fl6
	drK13SoHg5MJ5xDYT28wDUP13tY2SntqW5mmnBckhgSaxcMLsa2YX6gGPIxIngIbte6m1f6wBO7
	Pt++tLqTTOJBhKYe1i6CE/dr1fCcet0ekpBKxvVkBqUlHHSbQqkD4TpcTpG/XOAcAimq+r74YaM
	9Nh4lIqPAa6STfjcVhA0e2QtKMlpl3rjaxiIv8tHK9DjuV8W5iCxEgp4kNJ1et4MoT8VjehY3s6
	rcY73IH6zXyvYMACb3y3jFx80Ni4H2ZMHBofDlGxAmhBqE9yJ0/LkIfhj7irzyvgIfKG4l9091o
	4c1nQehSaDRMe5RqDkYKYsQUuxQKJI3r3WE8tqdLIFQcCvR4Dx5JnC+QKXmzs4IAbIpeGOIEewR
	zghEKOBZ1CNMhLDH5MLdff/YteLes1pd2gLo8NiB7xmYYvZv1HrJABKxeW4xij2DkN+YU6su2/F
	IbwcpT9ceu5pwEmeQYYMzLi5a6XbxpduAQs=
X-Received: by 2002:a05:6214:4882:b0:923:b679:718c with SMTP id 6a1803df08f44-923fc110ed1mr135729396d6.26.1797278349545;
        Mon, 14 Dec 2026 11:59:09 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-9240795af58sm42991366d6.2.2026.12.14.11.59.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:59:09 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Steven Rostedt" <rostedt@goodmis.org>
Cc: "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>, "Tom Zanussi" <zanussi@kernel.org>
Subject: Re: [PATCH] tracing: Compare field offset in compatible_field()
Date: Mon, 14 Dec 2026 14:56:50 -0500
Message-ID: <20261214195650.0b088a095af8734c@gmail.com>
In-Reply-To: <20261214144818.0b75886c@gandalf.local.home>
References: <20261214154811.0b25605f2f163195@gmail.com>
 <20261214144818.0b75886c@gandalf.local.home>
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

On Mon, 14 Dec 2026 14:48:18 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> I don't know of anyone that uses named triggers and I'm wondering if we
> should just deprecate it instead of fixing it.
>
> It's one thing if someone sends a bug report/fix that discovered it via
> using the code, it's completely different when it's discovered by the new
> AI onslaught because it's something that can be fixed. I rather just remove
> it than fix it.
>
> The commit this fixes is 10 years old and nobody complained before.

Yes, good point. I found this through AI-assisted review, not by using
named triggers myself. I'm happy to drop this patch, or to send one
deprecating named triggers if you'd prefer that route.

Peter
