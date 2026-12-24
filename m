Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101977;
	b=2vzbtTlm6Ep3GNm/u/DBMkgj8+CXtJUjX4fGvTHX7OJJoqftjRCZq+jaXAshUWhXMWT4
	 gdAdGZExXj/2lFdxmjyFzQopDRGZfH1sXnUAvA0NqOxE5amamf67GMcigCATrMQm+Hz2p
	 YWoSQe728Xov1shr3WPgQIxaihYQD5dP8y64whlhOP/NZbHEqtWH/UrTQ3l769ahI0IGz
	 hxleFQVlxxb4cfQJLsBfj2AirFL2mlVowmG0/B+cpP8KdYevVxfqxuO+jFl4EDtrpdF7e
	 hJn6iB8Q2Q0p8dTUFjrSpSBgtKgIG6ngKtlAZsKIn+1I6ZVETadTK4RRsacueY1wylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101977;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=C/PYoAnk+nDVZf54z7TYwyfln5bc+g+YskMZldkks+5gI7NetZlqW38vEwv2tVHbrB09
	 Q5z81v17D+zIf3h/TfRh+PfVnI7JNVHqE/taAPEiaxk9GLqEIBk2GhA6f7V0SLU4XHcdh
	 j1yE5cAYSq+P2BiWVXF37JvAW6EVvl/WqF9ZqECmQgzBTwZ7pDW8okgSAls/o8llzic53
	 Esq5wDviZCZnQ5MMqlINpy42FtXX4f2PW5Y6hBdXUdwxifDlYpe+weUyflFQcl1L4Hzt4
	 rb6mCWx4HcfugEYt8OdM5DerBlQeMedLdXV0kLHHxyOasUoytVawCJmqk/CjDveUYPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HAvKnW6K;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KzSd10cM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBD7606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBD7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HAvKnW6K;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KzSd10cM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798101976;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=HAvKnW6KI493ef3A+kbhD0+BdX+tr8nvMSp2gvINsFScyL09HssMjdT83yJ65n0swvdKxn
	rG8BLy7cfoaIKLLHL55Qe4F2Q1+jXpvJxaVfPBe9MB+C+ezXfF1OM3kgyPrRKNMtH2xIBm
	g8u7qmOCPq2L6p7xo31+T7sn3FEvyDY=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-128-15fz7-BjN6KWiCqqvfBBPw-1; Thu, 24 Dec 2026 08:46:12 +0000
X-MC-Unique: 15fz7-BjN6KWiCqqvfBBPw-1
X-Mimecast-MFC-AGG-ID: 15fz7-BjN6KWiCqqvfBBPw_1798101971
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso23783555e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798101971; x=1798706771; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
        b=KzSd10cMA5nUKptXUIZ2HDVE1w+Rb4Y0m/P6VR5grBrYy/UAD0QNAr/mbEQjJVHXtE
         mpHYX/6ZmGihh6ViKGbTkG8PNA197OCSuwXdNMIxIf9YXqqIhEO262h574+sS2YYpjep
         HeuXQK9uy5+nvgDwa36YgZarvktTEDTkC515XzZjPr7iK8eWsQEok03OLEPcyNLacsUO
         d1gPf0FPjZguIGC3JsJBIgrgnSzzlh9TShqIaKVrmh3pGCUpb8uOZVpFTx6pEexvy4Ec
         VgPqMplnS5G7LLusx3iep/qu6HN5NtT9w1Wz9bSN7N7/9ciPixzbq49Ypu1fAWNBL4zr
         ekKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101971; x=1798706771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
        b=CMY4j3pbwAqyQTvjEcry878j9fQxbmLAI1nKQFvNruuxH1wviE2iUy+ZJblSoL85lb
         0t275SdFRiACmRF7AjtNypsLB31HN6PDuPf14CdIMvOY3hArYSNWApwIEm1WbkxXwAjJ
         T/v0AkkW/8wlrPuuPMtrtZpuXumqB9zFbEdVr6KgupQS1i9igWn3YZQrbBjwSpJ4HFwH
         7YK5qf9OarH2xhMB69dpPEUqUu0pR8JP4GHLDcXRSdeGFxVnzNIy0H/shKJEtpEFeKek
         fQ20B5jTbRQsvoNiTyHXjDFW0QLz32HV8Ge8Tuwtzbv+C/2MLVw1CAranOSYeHaKVCH9
         B2pw==
X-Forwarded-Encrypted: i=1; AL+hErGPiS0LY7pdAFqofZtPNuC7PNdCI9U1zrMSq/8xdHxPpAa1UReip42RcJGTs5FRQzkrKZe7hghyTqtSYaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAfeB6iDsz3zGaur+09RWWfO+lNOujotOjmmDdLNnk2XxLlT9T
	bzMX9MlKo76xhA2ad3tUcDleII/PLygvi8lSuIw3f3nRX4H7CDssFlBibAUHIn1gtbHqWQqxuNR
	5KTT1lIM6dBll2UXEaamnY6pealQdSK+FhEbs5/Sk8M2c1/EIOiGqe4RMSl4bLEa4hw==
X-Gm-Gg: AZFdTZeAu/jMTVV4ELsZMGwGrrEPizpNXsDymMGQ2rBjy6fH1uXcogLgkgcaqpgAXlD
	akHZdP64nLr6O5abuTBxVt8e4NK0I/01/W8gIgeAAXyK7jR9rE0C2uftrV5e7RZd1tjpd9qfzI+
	0Q2eCWBPkN7NCES+5k0cDnjrbNV14MqQOLX9Mp+uPJGBi9h8ppzdgpJg690akKMYMT/asMtlU25
	RiywxD01I8OhK34Da7eIs6ECkgJBeKIegWXRWpCihQLTyStE3IWzwv66pwvGaYWAWokeDSZbQFC
	wt2QelZwLT137T4aS6KkKQu2KhOutbKjY/PHP7on1FAP5DDxk0Boq22ym2WC4gw7ryp0ZXokECV
	GNzOaSQEZ112Oy5vT8y/UMjPyBs5tXinHtZgnQnFCtfsxVM4P3lDF8A==
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675645e9.20.1798101971369;
        Thu, 24 Dec 2026 00:46:11 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675305e9.20.1798101970907;
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm26556868f8f.42.2026.12.24.00.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Date: Thu, 24 Dec 2026 03:46:05 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	Sumit Semwal <sumits@kernel.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH v4 01/25] virtio: Add vendor-specific device ID
Message-ID: <20261224034535-mutt-send-email-mst@kernel.org>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>

On Thu, Dec 24, 2026 at 11:27:01AM +0530, Jayant Shekhar wrote:
> Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
> vendor-specific VirtIO devices. This allows vendor-specific functions to
> share one VirtIO device ID and be distinguished using their vendor ID and
> platform description.
> 
> The value is proposed for VirtIO TC allocation and must not be merged
> until the ID is formally allocated. The DCP function driver should match
> the generic device ID together with Qualcomm vendor identification and
> the DT-described transport.
> 
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

Right. This needs to wait a bit more.


> ---
>  include/uapi/linux/virtio_ids.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
> index f9056af0c622..9a8b6a6a03a4 100644
> --- a/include/uapi/linux/virtio_ids.h
> +++ b/include/uapi/linux/virtio_ids.h
> @@ -70,6 +70,7 @@
>  #define VIRTIO_ID_GPIO			41 /* virtio gpio */
>  #define VIRTIO_ID_SPI			45 /* virtio spi */
>  #define VIRTIO_ID_MEDIA			48 /* virtio media */
> +#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
>  
>  /*
>   * Virtio Transitional IDs
> 
> -- 
> 2.43.0
