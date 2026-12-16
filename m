Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434826;
	b=Rufphfe2o76aUGArMc/9i9mLiHzH74VRHRF6bdnJGt02yOQFNKqPI5M3fGN1XDnv6aSI
	 ToEzMnkvZQSb+fz+1K3IHMhGfCoIwcxLqYYCFa6m4jRDp9Gg260qFp45+/E1ibaNOpetI
	 NxtYo/hVJPJaqwzcpxPwVronxCH5McoHAOAxSWQgi8pIKc2yScnTtJvONj6F2N60xJokf
	 1tO4x0NtyoV9SHmVA9LbWnGUar0AsGoE1EUHHnxHzvTHmjlAUpESJtdH9e/Qyajd+yzmx
	 yFwuYllnmshHiWY7dVJxUumCYBjsXV79Q3EvrQxfb5ZEUG3QfZa7v8M1APMlJty34PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434826;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ts0rs+3H8JIRYCd54ysB6IRx8CeYmFwo75QVdRNPRMY=;
	b=4v8hZpasIOPCiYFDuS+1JChb0+EZ0VnTh4f7hC1JfXJgCCUDhJbKgj5EqKs5GtD06cCv
	 z/s6DoNB28YDIoc+Ey+MKSu0bWKhRKI4H9+wJ31svXmpKFIMLpb5ndOabtb6h+vCxBFPw
	 3L3DjrOdamfwHKG5cEyumC/6rgyRpWtxvslayHLZAtxk7/GEfO0Su9I7TCqHoAcqi/I2c
	 ajNYMRT4clwnJybELKehoaZzhaPUEtPHG/rziZPP+ONlLn4IOkSe4HYFm79YKDy9E5CYE
	 z2nyc/pcBGBqyl7jBTRwrrp5dHyit3vDLAf3uw0fwvztd4aFIW5o7E5iJCa/EQxZaHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRVx5Cl5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lfnZHhVi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25AF606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25AF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRVx5Cl5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lfnZHhVi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797434824;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ts0rs+3H8JIRYCd54ysB6IRx8CeYmFwo75QVdRNPRMY=;
	b=eRVx5Cl5yDPH38UNGa9n5pKEj2otPJrmgaiFsgdWZkOyA2uFconXlWDsXuNJUUvSjUBtu2
	pZ28ITWHrVCl639fd++BRl7Iu2sONXc6lLlICqy0NQThw9w4UWfIH5RudfxuNZigUD7I88
	mWu4WcddxD+2T8zf6eMF3wSlCqQNO9g=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-468-vTtilk_AMXS0E0KLOvyxlg-1; Wed, 16 Dec 2026 15:27:02 +0000
X-MC-Unique: vTtilk_AMXS0E0KLOvyxlg-1
X-Mimecast-MFC-AGG-ID: vTtilk_AMXS0E0KLOvyxlg_1797434822
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso1766043b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:27:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797434822; cv=none;
        d=google.com; s=arc-20260327;
        b=SOXdgHqv7SJYA80/fF8Jc6+iVd1zKHgD1vqQTo2UZbuni9A3IwqhMtAZdFnYv100ho
         R+oRqPASHdxp7q98tOfU85DIvMJd33/KXtMls13AHadLwHeEgLobWS9NCJK0wo8t7bII
         ceFYBd7FE1a5f9WnO8GaUr76QBqqzUPmc9uj2XSJ/Wc0XCPz9Rj4Tvo7vcgUfXKPxY5D
         NITMpCK048XlueZ3ibFmqmYEjk+L1063BNfdJwm+XyVGKZtkGvPam2aD+Q8ll8Xn6hnt
         Niv+QEgIBrfKib5mMv+Ew3YpY3yMbgNd7GvT/yqY79U1o5Qn+H4pJlnmgSgReV0jgkUE
         n4LA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ts0rs+3H8JIRYCd54ysB6IRx8CeYmFwo75QVdRNPRMY=;
        fh=4EGm5TexcxMMPd3PouZgtsFeAM2v5kT0GWT4V5+Sedo=;
        b=MxpA9Cc2r4ipY37SXFd/WDznzgQV43Ix0J+ZTioCXrXMYZeuQxwagafkn1zSSH+N1z
         2A24dNosZwVTYLYcJv0oDjZWOYe2p7/T+R2nYKXyGkMhdjR+f/JZYznRQwZrpU9Pwke5
         vTdpWg1AyRCGpbyuafOm28YbSmjeEVUJy67xHmISeL4/TQtYAybp2ktxCegNheVtTJCk
         /cXKmMHwqM7d48Cr4kWjZPIsk2S+oQ2u3oJKc8YyszZSCxpjL7ravk8LGJviAATbf+yD
         Q6EJVJ3b1TtiyTng/LCDSo84dgX08TAo9oGqZrjWleb2HqtNrqKzJe12Z37NGa1E3II1
         RoeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797434822; x=1798039622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ts0rs+3H8JIRYCd54ysB6IRx8CeYmFwo75QVdRNPRMY=;
        b=lfnZHhVio54vcQIspulCct/xBhSb2Hy33wldNN56CZRmThJ1V74FQDTaj29Kffvc+J
         2V62d5TN3r3xoAdfRZtwFj6+q7g9H/sHZDWfATyGkD/wOgqxpnZctmUHTVrXkVoBljfO
         Ggxj/rPD4ceVeLlfE2uzJ23GEDJgWuG2aSinwdngwP3mDREgTqAmGNj8Atb+XQGJyBc2
         FOktcJBKMGHx+/UmkkFXGdr7u414JAPgaxeXGsDNtoOzhJILZs/OWsT88ScRSqgOKjGD
         LcGe/1dbMLwPLWp3gQ1znZcPUJjMcV/d7DNwOS2OXZpVsmMpx+2SQCdqmUdN5Svgi/2E
         kalQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434822; x=1798039622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ts0rs+3H8JIRYCd54ysB6IRx8CeYmFwo75QVdRNPRMY=;
        b=J8UrlEaQtoEr4pSdzWLcpImL9fH+RIn4lKmZeGtub7EW8bHqUUUxDnnF0JlTYQQn0s
         Hm4DuhoFNmPgN9TwzxXyWh5/g1QNCHt/qA9cXqHnAcXDjX+zasLhO9NO51nHXTjSp/DV
         CDcahyKyQF/kqG+Kx2UANXHKym3ItVpm1tYml28fEtKDRGfHIjBrZo/BxRCnjxjeqmsl
         LQLc0p+pe9r6VYf16rMDVRbRmt4ntEiYOqlb3fD/EbKfIrRZeNlsK4ItGOzQNGlB3hGD
         UY7dg4O7dc6OVIdQzn20j79hWioTjgqVO6ROZ4ANuOhDEqb6KFNA9MHW3g6NX5UvJ5s0
         hETw==
X-Forwarded-Encrypted: i=1; AL+hErH8l6bpRuMrxZvLDqlg8Ypj21AxbttSBrmVkPmMEEbF3HMIIPQERmYTmIMV/9vBYjyCmh2tOoRpAIhvicE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEFQDKOhYzEa3aX5Ij7wmwjXIgLslpDYo0vMS0u7ki/K5gZpkZ
	mjSIvMy7Ja1dwa2Mx9y6yUPXVNZSnIPvfGox7yC+6Cl6VpMu4+iB1UiPYsXGusAPOUaPJKpY892
	02xAbKtG/nZHPUMk5A43EYcprOEkfs9zp8dBXUlw9OjeyDCnuF603jlYmGAJ28gPY9Nu5cLV4va
	vlaADLIBJjnqefGntZMoBYjisIepQAoqGLS1UoHYrD
X-Gm-Gg: AZFdTZd/Ypv62/22UIij8ftKL8zxTer4ZYaoEWTEOSiceJIXVwEcSXfdy7237CwtK79
	YB4HYqT8SbPPqLxGCEjP0LLCQiYWn4lHlSjGc+zNTVVR9O4RrkciRcQw5Oc0kdMBG/U5xwkoc5+
	ozwzAtgmS6YzAd1lO6cH/jvmAg377Wdd7vdrfhGEx21Df/tLkWjYrg03m3m/CaSWZQ3jOJ7JG42
	umYLkGw4wv/w4ogUnve+H0fKg==
X-Received: by 2002:a05:6a00:1746:b0:8e1:3ccf:bc40 with SMTP id d2e1a72fcca58-8f08d3e6ed0mr2510504b3a.46.1797434821440;
        Wed, 16 Dec 2026 07:27:01 -0800 (PST)
X-Received: by 2002:a05:6a00:1746:b0:8e1:3ccf:bc40 with SMTP id
 d2e1a72fcca58-8f08d3e6ed0mr2510476b3a.46.1797434820885; Wed, 16 Dec 2026
 07:27:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795262546.git.chaosheng.qu.linux@gmail.com>
 <b52251473d0f5f87e7041d2d2de7a7db8319cff2.1795262546.git.chaosheng.qu.linux@gmail.com>
 <CAP4=nvTHmH9tiDa2eN+WED0jgTzCACe0GjGzxpgtfN4N_+SZ5A@mail.gmail.com> <1797343270.110852.5498857502380@163.com>
In-Reply-To: <1797343270.110852.5498857502380@163.com>
From: Tomas Glozar <tglozar@redhat.com>
Date: Wed, 16 Dec 2026 16:26:49 +0100
X-Gm-Features: Aa3M54plKuOCuxlDkYT16uITfQxYj73gJvLkaU98H8V51vVn3NRYXYR6YkWv5D0
Message-ID: <CAP4=nvQikUm9mQhLa=cZbYBOY7KNvA=8xE_Ynp=1DOP+X4FOEA@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] rtla/tests: cover cleanup on abnormal exits
To: Chaosheng Qu <quchaosheng000406@163.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:01=E2=80=AFPM Chaosheng Qu <quchaosheng000406@163=
.com> wrote:
>
> Yes, that sounds better than a separate cleanup.t.  Reusing check() and
> timeout keeps one harness, and a 10 s timeout is long enough for rtla to
> install the handler in practice.
>
> One thing to keep in mind for the SIGTERM case: the instance directory is
> created before set_signals(), so a timeout that fires very early can stil=
l
> race the handler.  The /proc/<pid>/status SigCgt wait in v4 was there for
> that; with a 10 s timeout the window is small, and if it ever shows up th=
e
> fix is to wait for the handler instead of the directory.
>
> I can send a v5 of the test against your tree once the SIGTERM patch is i=
n,
> unless you would rather fold the test into your series.  I will keep the
> stop_tracing_us reset test out of it, since that belongs with your reset
> fix.
>
> Thanks,
> Chaosheng
>

Most likely I will not get to sending another pull request for the 7.5
cycle, so feel free to send the tests as a separate patchset based on
rtla-for-next [1] which has both your SIGTERM fix patch (without the
tests) and my stop tracing fix patchset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/tglozar/linux.git/log/?=
h=3Drtla-for-next

Tomas
