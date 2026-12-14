Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290973;
	b=1tY9lDPB6et1bUW7/oS0RfcxPHJQXLVEST/8uAxJfTOooLRn1j7cqcE9DEuBnqNpcDQ2
	 dywLc8+5OlyAbZJVwPnBfbolW/lcoi90E3Y6BMw3xmawg3p8rpaYgUqvEFRhXHaS3wW7w
	 VVD5xKfdAsiVSj18YHvaSdOtGRftl4aziI5sSXz4DxwXtDaj4JSIhQBKRsVjbVfIWT/gH
	 2iy+NkJIF0xl39nveVS5PvOHfzD74oicGc4CGXPeYjE297fDFCGNtqfO4G7wPFOtKE4OL
	 DPN8fBOEcQygQrlhvvN1B72yXlGk+7wppvulos4f5iB1JdML+yYzTzNFL7/aSnfdbZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
	b=GrkBRy4HOW5uKc+G75th5Lil14QhonQCpAw65CrV3Tby8IFtAQyecNpqAxd1SesTESQb
	 GBvtkhZHVqnU1FoPjycNFWic4VveaDpWtUOJiYMw/Y4QokQWxRHhcwlj/XMLEVFQjqQFm
	 JMMeK0x6dZ4PYcDMZPm5/uFlg4f4529iOBOFFw2uhC7C9wyjs43P3gynpFyeuYnvWm/tX
	 rCDEmYtXf33+4sRUhUYH/es4F84F7ncH1ec3DPf5K29TMx+MQPDNfQJBJkgU5LMfrRhVd
	 gjHyBY2bW7Q7k+FgWur0O+NncjihmS7G68xElaNm9N4qZB4gcyCy/ImZYAQ+1XLV4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9mcpsJ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BD8606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79BD8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9mcpsJ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso231724eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797290973; x=1797895773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
        b=yK9mcpsJmslY0QD299tgUMzeQSKSP1PqNbxmIX/bx6jq1GgtI4qdiu95qx96O9xH8z
         WPsYe+rfZYcny2MM5lSQb9CfLQM8PJWC7Gvoudl/jCcocXYs5uXjTnzxs7Z210iGmfcG
         r9ONhWP5OYkWs2otVhqmxppJlEdrtYlKPpcHaY34zH5b2PZSDK8rGWtiNKAaZOflaRq9
         M3PkL5+HlXy2t8AZmrk9lu9UHyWFveu6QeDdrh4WzfGEwjD8XAu+gYLOoaPFgM//Vwlg
         G7gMBEhrCStHqh7co4kDsqv/KSdOSgdQJTADRa3/ci25te57p8qf8U9bYgmIALXYsovV
         aRvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290973; x=1797895773;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
        b=R/hnMxx0zQzvwuHo8YAayXdzZnbNynjCE9qv2nleICYCYCDiqnV0wNIhGMpJ7L59tB
         WHFQiHuFqDGZTPY28PvGvHq3G3NaWw6PU+nVnXqlfpGjYdqBdvr/g+xMb/jf5Dh4s9xn
         TomAdcXzawLtyR7a44c+fiZetmwe4tjdw8c5fY2YgtWYrg1q1PlzN2lOh8k+wtfDtIjf
         QnLZiW5dgDVd0n8+Dntbf24eAs0cwV1X3KvRAZWpqn/DhWJ/GNmykhgecrq/75c3daNG
         LNzpj1SE15EZ45jyKFotH8tqTzQxSBbbu7teSA+qrhE0ARExrlJjmbVtj5XES5+fKS32
         eoqg==
X-Forwarded-Encrypted: i=1; AL+hErGRXto9tdlTRdZpkUnL8rs5N8bg3YiyyeGwzb6qFkAMu0EIOO4KNLePSfpIhX8y1WZQubUS1v3aOgLRv/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCKcWpjE505aI/h7XijOuLFgNLNJnH0lfa4BYr7xH0Uw97WfKz
	/Zru+HNZCqBl0xvr3EF6f7sMBZ4vwDI0M8zKO3l6jVfbWboz6a0ZqFR7
X-Gm-Gg: AZFdTZfiVvtj9tKkgvNdtwdg/CYygKhC9w//9pjCYxzaSsHDOVF62peWvFSrRj5F0BP
	YkHHg3dfy7mgoYnbRC8Zf4CU4eyEi1WcMV6t6mpOH2D0F7rJ5uYpKnD4+2K/p/NfWE9hETXn2Z9
	OL03XIQrl76yUfLDS4z9u9J41WtM1oe/cdXUdLwXqZ8huyUW2z4nNHSSboY1O7HsX0ISM+B0qTm
	UIVwGmdq1Vdu5zhn/+Shk+7HtLJ4j7j73lQ/yDk8zVIqlSoxXq4yLqtC286TMgoQaIcuvJFuXe4
	+XkM/btq4puVV4DuaXfWpHa7jhc7mhuUFWFNLubExtpoaeHVitgdAV1m1OM+t8AVhUyTijhKK2y
	Ffi87Wqh1OMcFnj7e4mftoO+y/9VNmciDwC4gcqTi+LMf4n+b+l/AvxsOfjBzeOa/WWrf1gvb4B
	LQtmHkIEqRIwBmrudaPIL/iOzgXVH/c/fDdCAa5b86eRRRIGNNI/acXlAeZIVHTYiSUw+cW7r9T
	eVLyJgk36iHXyZXCoK5vAtg+zGe9iXATxv73l6x9qNQArendibdz/IQDgJX6BXge7mNNsFZX0Wn
	v5Hk153+XOldL5ldX3EloRjGP6swa+nnwg7kq0iGzyAcwFagva0vmnaZdEujhQFzXAopCiH39pr
	qp/LR5W4nZm8Vfv88W1T5BRFjgBd5+SNM67xwRgOwh9ZgR7q9cfucrwQnXRs1
X-Received: by 2002:a05:7300:72cf:b0:387:533f:71d7 with SMTP id 5a478bee46e88-389fc953580mr9768960eec.29.1797290972256;
        Mon, 14 Dec 2026 15:29:32 -0800 (PST)
Received: from lenovo (r186-52-237-228.dialup.adsl.anteldata.net.uy. [186.52.237.228])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm119626c88.12.2026.12.14.15.29.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:29:31 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2
Date: Mon, 14 Dec 2026 20:29:12 -0300
Message-ID: <20261214232912.1689603-1-ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayBTBmvj9kaD476z@monoceros>
References: <cover.1797215076.git.ldominguezvega@gmail.com> <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com> <ayBTBmvj9kaD476z@monoceros>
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

Hello Uwe,

On Mon, Dec 14, 2026 at 09:38:32PM +0100, Uwe Kleine-König wrote:
> auxiliary_device_id is already provided by <linux/auxiliary_bus.h> and
> <linux/mod_devicetable.h> adds several *_device_id more that result in
> unneeded build dependencies. So please drop <linux/mod_devicetable.h>.

Right, <linux/auxiliary_bus.h> pulls in <linux/device-id/auxiliary.h>.
Dropped for the next version.

Thanks,
Luis
