Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820627;
	b=D6nbhcIgW4qU120+zXjv8hW/dai7x3xJs4cId+HqTLVryc+mlSYeuOjFhCO1w4s8DT4K
	 ANdR5l1qZLiejcZ8mhjFLbvc88DtLYHwjvZuWG7pjCalmBzewqfNt4S1+4PNasSd6OD/j
	 HUkAZ9FDCZ3P/Ry/2qX29J6PUhSXAaey+TdAnwvsbBihQoFb4TxYqm6NIlrpOOoqqcSPP
	 xPuzUs+DoNqnAJ9BsoNaMDNCu0XGRx5z56qZZSw2N/v+wkA+LR9InLztaQUwct+Its9R6
	 iOhBSl5l6ok/dzIn2jYyO3qSFj15IAC6oHipVyt2whr7/aa5ntKo3OhN/lJvVkzJTUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
	b=DprpuIvpGwbMYClcouD5zdnSUl2TASCk9TCk1vgyDw30Bdn8VMwyJ1K2smpGiOMTNQTW
	 9cjqp+uFr7PzY9CTOVR6Euq+p+6faz4iQt4Bhf5wBoOHvEgUFQ16gnIxNWZeoL/BMqgC+
	 SVeDcz08OAzLQrYGIg6vfgPt3VXttTWjIPoSH/yAo9DJM+TFhOJaYp+gf91VCfy1QAeeM
	 nafC68vIfLvEjAfLH2zwjLtXvv0ZbXZRO/sPLabMRCq4s/x0M+Yp0wdK1FfyFb5Ntf38a
	 Nak6IicXuIN9C4XXq3xGxEIeMuhAE2081hek+lbUXxfEOSgwNVOQZqAdTOREXoHYj+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3IqWswB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03BE606A69E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A03BE606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3IqWswB
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b724a664ebso8223737b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:50:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820625; cv=none;
        d=google.com; s=arc-20260327;
        b=Y90p+WGiJE8P+HGtl9FSKEoyXcZkU9NDEQv0qn9CY6f2xqwBQiP0lAOydDg1ZLlYMj
         A1Xa1/TDXO98i1lJEfLyppO4WG1gsH9RqVasDFtvzvhtE3FWI6H0MtZVdWm4E+lAlrfy
         wHVoB2BkB7Ct+kPusJWDSSHa50NB6xsC+RJ81cFL62TjZjZU8/oE5RDeseoKBVTLS4ev
         AapaC3CH2mRvTyVGTmeHsNwxIDumt0iSjvWqrLkzgXN88a5/9cMMXMMjzzNxY0BQNy4r
         4qtBIOp+c3EzWZJapT3UHAkJMMyAxNR3iOsIjcNSD1ikkTUvIfOJS3lzGotLOMHfUt87
         8F0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        fh=YYIlUUFcqDi9x+XhIo82NSZJhRO/Fi52sGnmEd/68o8=;
        b=LABIgb4WTO2gLPsntrUHPQjPeFpIfW02dKJ1cECAEOxxdhIF//zZa+F8lLw0K+PEuS
         sD4RJWSjqni2QHhedI083LLNKri16u63fSlnKNTzPGoa+bQ4x3Jrcv0UM6YiA5ARxA8I
         4xUkWkCWowugAf8V0rR/XCaFGURvQhI7sXndYA67yu3ESIO9lv5MXivu39z/f4OCoiI9
         3mL4XdgANoICdIf3QV+IHLiKGPHI8J7bHfiITcmM0gUGvSwFhJDAUbUnhRJbeMfzobpp
         IjSbs3L+8KcokfA3n4+S6lLDOAvmFmEKgELfRpWRVd9vDdan989+KBCqk599iBiuNhYG
         DExA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820625; x=1797425425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        b=T3IqWswBkSrvih/SLAJGcaqcopSkiMWz4xZJaXfxAwiplE5XfV3C4vwwWbbZkQd3Oo
         z5u1Wzc4du+OAxFud/l9BVn8gwb4U0oX8qNo+3jTQxv4lQtLNM/paXoigXK5yN568Hny
         Q+3rbuWdl0iLURjvlmA5vTVXYjoIxYMsxGPx2crpjg85GQ37cmVSiSwy7+zH9fXYmuNR
         e9DoPHc9ssffNXVk/2P/Wm/RBlI/XlZtOVHj8KhtI3aC/GMpgG6e3BgTFXIyT3C2NaIm
         Q8RRbUQ7oG3BT/1T7LdlJ0agVuWb6js+QQ1o1hlJmZDzgA1gP4t0YYkS8rdPhM2Fe9Eb
         wnpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820625; x=1797425425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        b=kSPVN4lrh9vwFRJOeJEaLT+5iZoyhvWtNLmDPPhgiD6RVvUji2XRCroRIgd9mKB/CA
         0n5rJykZCG8VimnkIZEnkv60uGf49oXXrXCgSgnDATRJ/C7hcbv3Dga1TJdh4ZIFMYQI
         Xnb6ZdX31Z3o4JJVKuWY1u2V0DPsAKDYEue964Ww4VeNB7AL4Y/9kKkKEUxAgIa9hZni
         5cBWu8TdPjVjcrYvzXoMqDetyNwnCXg8tWJtvE2o8ddUYM72Ikbj69O/HovXtYRsXj12
         zMgaWfPa5TewJ5cFDF+qG/U2gF2fK+4sUPbq7cKsfj6n0mw0jdFZdsjF6iTJkVWwILb2
         n8Yw==
X-Forwarded-Encrypted: i=1; AL+hErHzoSSAF7SP/pt91c9IfDd/xPnjeeifBE1jc9pIq5TB4ResM+JUhyRY99oYle5GE0ithmAss13zjEzwABw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RXr++O81WEKY4t4SxLt6yBzSR3hFxJRLOvgz2gpwbXglCjmL1
	FdoTJF7OWhVOV7wZW+3SYH7CsQ5Qxi5FguARk4ngztOfwlozQmstEvRFFGelg9XVAOj0YQ18aI6
	P81/Ow+RcUN8LkDdNuoUH8MwhrwR0deM=
X-Gm-Gg: AZFdTZdcePKFIv6WNxiUoQxwgt3R3cYYVfm7ccYkcaYPeNp6wbwykub1iT4caCSeuMR
	ZKx3gxEzU4X5SF/ZePGq2CIVzQzOIofI9GtC4Q7rYA/mrZIqEytJupeln4TWGhJy79bX2S/xWu3
	BudFQRK9vHaYDBULhBLyZASD8npvl85cgwAYEC2wUe1fZoXZD7EWIbvW9XAdVlnGh88+Hiqz8Dc
	wsdW3jgF00v8BIu5MP0IYd9BswHBwUln8RM6gT/vvRxS5KbqE/ArDaiI2MxS/IzKxOEuOwXZoZn
	XxCOSw7rQRJengXRYjurIT5rNQ4yKuxVL59SQbWPWppPvp2AsVxMZl14oOD+9WECs2pbpxuyECv
	wukegFFwWp7t3KVYvhlEERF3s/5rZH7AGSAqweMJgkWz0hLYfRqYL+COPyYU4GFCZAEeh5n2ZID
	+hvsV3aVe3mdSP8L+HkAzB+PH76B++X5CT8vqc4+DSRNOXdL2cMhWkHwmQTobs+qOxwBE79leYx
	QPSJ26SFUg7vRY=
X-Received: by 2002:a05:690c:c50d:b0:8a9:e801:231c with SMTP id
 00721157ae682-8b735a55821mr8169117b3.20.1796820625450; Wed, 09 Dec 2026
 04:50:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
 <20261207-untrimmed-justice-525cc8fe8bed@spud> <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
 <20261208-endorse-bazooka-046a83f79a0b@spud>
In-Reply-To: <20261208-endorse-bazooka-046a83f79a0b@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Wed, 9 Dec 2026 23:50:14 +1100
X-Gm-Features: Aa3M54qm0yJiOdqSzbxrd4o7rZZ5MSXn1k442XBuY6On01KjREOYhSP34dLKQ_0
Message-ID: <CANpmGNtb9ycM3v+K2-ZYQCw04bB0VUrcSbJX0TnryypQ5ovAZw@mail.gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID transport
To: Conor Dooley <conor@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor, Krzysztof and Rob,

On Wed, Dec 9, 2026 at 7:28=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> > Their current lineup pairs less performant SoCs with the "cheap"
> > (non-STM) trackpad and more performant SoCs with the haptic (STM)
> > trackpad for business reasons, but this is just a heuristic and not
> > reliable enough, as a discussed by me with Krzysztof [1] and Yureka
> > with Rob [2].
>
> Yeah, I figured it was going to be something like that.
>
> This patch seems fine, but I would like the country code default moved
> in here I think.

In v5 and all previous versions, it used to be in here. It was then
moved because a "HID country code" could apply to any device, not just
this.

As I noted in my reply on Patch 1 [1], Rob and Krzysztof previously
indicated to me that the country code may be better suited to a
generic schema.  Could you please discuss amongst yourselves and let
me know which is preferred for v7?

[1] https://lore.kernel.org/asahi/20261207-b4-apple-mtp-keyboard-v6-0-5981a=
5a9700d@gmail.com/T/#mb42ee4fc79beaa9aa176248407d4418929212402

Thanks,
Michael
