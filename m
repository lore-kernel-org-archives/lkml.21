Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023951;
	b=QqUOGVJmNJ7GFrQNxxgZqVaChcFiPlZ5uU5C5by6Q4Lw5lXVnYuEp2FeKcq/nF5ugsiB
	 lQb9kk5Mwt12NNwihKn7YkbYp9atcDYHxubHsMg8d7RJGwhINNb4PDqIGVgDLLjKNEkkD
	 R6S7p56tSgpqrEQBjNJn+D+/ZLJASH8eMn68V4asgvvUzh47Jma6Nwr+D3Ln3FjIjOTsK
	 FwVIIHB2OKBx9fNHC/AXCIEWnw/r9g30UgpQBB/CZyl5Ot6kVRpTMucuZojghVS/z5Dfh
	 PolzmPaQ1ZnReJAkcscvjQ0vR2t2M5hgBfZDoFhAbRzikF669HLDjJ73/0YppXlkupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023951;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=MWNyyNqjmOcWnmIffZtF1XYiVks4NBqgTNMtcKJEFHM=;
	b=pVgn+2f654UJvz9Dk6sQAkUWA93f+qw8kFm1K1qPGL41/EQwo+LSJEn+DkzxvprrqlvN
	 xebzFXB2qACFvDiSP9j9QHtgS9qd8y59K2xIBM5ORj2gzBmcCzPq9AGRiJIEHU3LCTusJ
	 nl6D0PhAixDUdwYv2wwUpywt0NjCkkCazHavYTNGG60kWflB+gkH4vHLz7sOBUgaNKATD
	 vScFDMvUYlN66nIg28xDGJebwn6rj++CBZDcN2YUNbpYD3lhwF20ehpzVHsPMOCAjiGii
	 RDGXeqNvZPBSLyQF+9KXZkqKevjuKZp4zxz9WFhxmPyuIGb+5ecIAMI4okcRHpcYa8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ftm6IH7k;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NZKfbf3W;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4784F606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4784F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ftm6IH7k;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NZKfbf3W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798023950;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MWNyyNqjmOcWnmIffZtF1XYiVks4NBqgTNMtcKJEFHM=;
	b=ftm6IH7kmHBQ+cxxjYqOc7/XcTggF1SNgL0iUcjQezN8Z3uhCTL2WsHt9m+hA4Yf8kI2BF
	WuW2jLe3kxZCd+2kksPcNaJ+Ti+einyPJY7PwC78jvG6fkHR02eIr0SL7+Qp+82V6bZ1Cm
	Cx6LDvnoSQMNfPHg13wnJcsgMk/CwXc=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-638-1CUf3ugWMWqk_2-NexzvQg-1; Wed, 23 Dec 2026 11:05:48 +0000
X-MC-Unique: 1CUf3ugWMWqk_2-NexzvQg-1
X-Mimecast-MFC-AGG-ID: 1CUf3ugWMWqk_2-NexzvQg_1798023947
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso15680125e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798023947; x=1798628747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MWNyyNqjmOcWnmIffZtF1XYiVks4NBqgTNMtcKJEFHM=;
        b=NZKfbf3Whgp2exnB/obkkRlMct6sQbdlspFPd5F6CqEB+wxQasg5afGoRbaGo3fgTM
         LhdmdYZN40gB2Dj5GmSAif1vbHSmylVx8qNV00bHDSmf2++8tHMMD2mTqCriWHMqHSOv
         dydiA/Qo4/R85IIJ6wTBuyPVuzi53H0yZz/6O3Y1tpLn0fduTW43k3fG7xF4vSUXocxT
         RCbRtdHjHGDemhh9jRKS5JfpX9xJIPaunptYwXHWo3NjCLVkWCx+QFbl6jO5SB0nFhLR
         KDI78taWtO4+uPfAnx/TdSBQSfR5DDwTSBe7nEKuqBGuP1mDWcKhIXkuYQCG9xE4NuIE
         QhYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023947; x=1798628747;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MWNyyNqjmOcWnmIffZtF1XYiVks4NBqgTNMtcKJEFHM=;
        b=P78MuUOHDcUegJSJwYSp4WzVjtzumdiIcxKuVn1hyDYs2vc1rneFgv0f7sX5CT6qda
         tHJlzzq1whWGGI7mGEDGqif0sT3VTk68F+rao3FjMwDlEN7M3v0a4JwZkXRJ4E6nOYRz
         FM28MSQI1iJOohcJhdsJMeKpRBJdht0lXgKTG2eTDl72FmMjcO13W09564GHfCnF/8sd
         w4UW26u6RcPJ592ytL6tD/DTIEBYc0vFIoR0fXjuwo1QNj8tVz65vEUSuyU1y8xwG0Ly
         SNNtbj9Jf9uX6vIT4Nll/Jl/iBI8Psj5G/OP/umwnGTB3Mz+fD6rO5cpPKDUR8U1VmBV
         A5mQ==
X-Gm-Message-State: AB4q+uGRKa9ni1QGR+Bz96zfta41JQWFVVAmR49D72oRb8+K5scjqGcF
	395xpxax8f+3BMRG0ml5mLosmiwCBrvU7DRpMk/FvPnjR1WhudN5pxTDceL1+N8neTJqRS2+faG
	dj+x0gPrskQA5Dotl2T6o/cxI7fUqjBcIr+HYKW9dOnK+k14nRYfU7vo8CKl9R3HUOQ==
X-Gm-Gg: AZFdTZeW7dB393qNcXI4Uen0oHs7a6r+zgMHZu1j0HPI25W6x9g2IfvQ2v2T1CneGRb
	VqxagpN9/Y8KjDk7eLyQTGjfx7WlB4RlaK7Pw8N9+ByH0xD0jkF94e/XdWkDfc14FubiDbXB8d+
	7zB/qjeVDetc8x7CBtVyGkH1tjCddLxP9lnC9UqKooznXyaSeTfnII629IOG7c2dsgK6JuJ9cwA
	Y7nH3zVu5LSzhtXLFs3dx3UobVyYE6iz8BtL2bhafFL2Ac/WKHYC1WlOqkbNou09obh5T+Qw74s
	mbQmYuGclcfVk9R64Sne8hSvFpI6OoqnYPVPHum6mjbCdfAampbXIoDjw9E3/GHeMJGaMzpteU3
	bSenVuZWextjgLBXFHnrB6/xoSrD9vZSijdychTFcmsxahHpBQybl/swO3BV2bfy7271jZF5lIh
	/fZpgvB42knp41DP23JngyDS5SnUSw+aEsbiMy4WjpUDcPyUuabA==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr104573725e9.31.1798023946716;
        Wed, 23 Dec 2026 03:05:46 -0800 (PST)
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr104573325e9.31.1798023946168;
        Wed, 23 Dec 2026 03:05:46 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm310526455e9.1.2026.12.23.03.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:05:45 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Albert Esteve <aesteve@redhat.com>
Cc: linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann
 <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the
 drm_display_mode
In-Reply-To: <CADSE00+H9qmJHfGbDmY1ijmNvqj4n+TBjRQs=5Og8kfixcYsgg@mail.gmail.com>
References: <20261221155752.2331589-1-javierm@redhat.com>
 <CADSE00+H9qmJHfGbDmY1ijmNvqj4n+TBjRQs=5Og8kfixcYsgg@mail.gmail.com>
Date: Wed, 23 Dec 2026 12:05:44 +0100
Message-ID: <xlv1wlp0mf3r.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Albert Esteve <aesteve@redhat.com> writes:

> On Mon, Dec 21, 2026 at 4:58=E2=80=AFPM Javier Martinez Canillas
> <javierm@redhat.com> wrote:
>>
>> The driver is basically open coding exactly what the macro already does,
>> so just use that instead. No functional changes.
>>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>
> Reviewed-by: Albert Esteve <aesteve@redhat.com>
>
> Thanks!
>

Pushed to drm-misc (drm-misc-next). Thanks!

--=20
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
