Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780739;
	b=H1caWVF4hx6LMtqr4yNOloq3WccmMVQVxNRP+WjFR/sEhAAwpLWNpQuk4GgTUERIUeM2
	 PbyKpvq5hOqbspal6U+OTKDSsYRqmjNlHzg8ntIRQhklwKfOXDPX+wcyPm02Zk8D0Fu3r
	 t+/DK/a3LFSdkNmdCN1NpqUDrVL6mtsN0d5EJ8k+MqMVqQaAdfQy+GvkHK8k89q0A+9Pp
	 Sa3JhdKGaeS+LMeBiXH1d+G/TYwzbB+RVvF1pjECJIMANN8iMQavP1RCKSAjQSaAa59YM
	 KWD9qsd2DkkOloM+C/NxYZkenYR9yU+hQ9e2gaBqz8RVNOkPT+3ywcGb727Z9cK2gVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZMnXMU2yOGvEX1QLTQ4PukrXbyis5bAArq34JT0dmvM=;
	b=gnN6ZbpdpX5sJQ5LdvOrcc/VAuERvdG4np6Ot9nHaSfA3uihL75pJppRslBWnHz4X8mX
	 YMHWAebyYIQuurtCCQa1hOcrzJx4TVL/OPv/88dhlKbcVpj5f4x3uRcs681jyYSJbhCcW
	 jlxBO3UhOxSDhIlM31pKwI6BkqjNDevPj7z2b3rUVEh0TeEbMmSnwvDZY8HUCqvoCKTqh
	 O1DyhGvNU7fFVuHuvsH5LvLCBrerKywHCpTqmXwdjtsJCzbgeZuBMigTAQZoeuBx9/f3M
	 74xMzkIt4HSPbMUa+ETwWfP8PynKUxGhi3UoYeeJyGhL4xDX3Qiu/fEkf7icxNA1uQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sZHxFUY;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F66606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F66606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sZHxFUY
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ab487eddaso2791390eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798780738; x=1799385538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMnXMU2yOGvEX1QLTQ4PukrXbyis5bAArq34JT0dmvM=;
        b=0sZHxFUYzeupvlVo6hzXcUuGLe9pofVnJkpBa8aYz+uhpKbYdsJ4/kwSWutZmzVyiX
         cKZDv38doU8mvdJJKGgD6/bBIsepk9HfoZom234JcY1wFN7i7MklxJJCZZF4jS3DsnDA
         RQDbpTg+hujSAr+3KlLJE3BB5kvG+BiW8JjPz7HT42qKOIox2tWdrzyj2qa05wgc0mmF
         guP6U3Q4j6JV1lCVbxcFh6qnf0N1p6GG3vHSDLFZ56rOIdQatl23SptwSVpMkwLsno41
         8zQxUby/KGUjfUktqWLF5p0ur9FT+/4pF1bFapg9l8jT/ISVTuJPxRQGDk8pCexLaXPI
         xNcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798780738; x=1799385538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMnXMU2yOGvEX1QLTQ4PukrXbyis5bAArq34JT0dmvM=;
        b=KOek4ossQbcqCg1k99bo8O1xvEjSdlCFMVtg21S9Jn3yUqpIXGU0n49z12MJVoblxY
         8r50QJDtqrdNeX5aALiyDtSGd7do+L/wU8mwoOf9AdyT5eWDdPJGCrSkQPm6hS0lF8F4
         3J86siqhX9JPhz60X6MMSJwyB+eh7ZXwxrhY/Gd2VqCA2InjqGGEKSe12MDfUm4uvR2a
         uGDInTnpVrGdZ0I4bDYOHUtrNQxZL9u+hZtv4In1DHw2joJrHMgmetYCKwvJ5rJJSiZJ
         cpyzmrYEboG6JG5fVFF/z4vNu7Rvl+DQPFvEflizhshLGgXYFOVVPl0UtigVYBgb5y7e
         Cc/A==
X-Forwarded-Encrypted: i=1; AL+hErFIjFhxFXDbD4xFt7EJIJrudtbtQaCdH3WoSvhpYeaDDsQXY5K/UMSzt9TpjSLTGa8AO6Zke3ZM0ecxkR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG18JgYtwhkoHtAVtJ5Z521X5APtiGNu4wOgiYWxowx1i8xvi1
	rSaF4R66Ybc+2dgIKnvmuqAsZNJhDFs/8AHbfZKn2UEstHDKhzLvMkj6
X-Gm-Gg: AZFdTZcm23SidzaykxorJlOKFaEW4kyHwCHqBXyqM6OtLY5WHQJ3CWa46YRSxSET6DB
	UCs9SUalLIY199K87/Y0yKSw/wr5JfmVQx9c43dgi/j6AR9nRTgBIV3H/plN9RbxmPbfGUTua8c
	34h1WNK0THy69fitkz193zeAhf9VjbtO7K1IWl7Bv0k6HmiUE+deaqDyn4zPtMrzJ6q2UUl20ik
	JWJiKIfhTkF5sGQMfzJe4i5X1uMgMHpFuU+tQsJVNUY/rmEgnt1N4yTHPadu7WUhvhU5bvQfSmh
	f6jMR/c164NE6ORmv8NJntUvQKEi3aZuO1uMZ5J3Dy41EGa8HGURlzAL7UGo7heTc1XCvNdZ1YA
	/ich3NGvyVVjPVaPv8T2W5G7fRY8qczBTvHA1/A7k3lYGPh02i3XNf+aIb/aLwFER3N9SeN9gvq
	23nIzWno8D8h21y4WCCAHus2RYbVnv6FYJ3y1Ud7Sl7cWTSScPrNw0PJgYYXWkZtJN1GK8aeFwQ
	cvYZeX0hKPNWtLpw9BpOQDIb+BOqi1ENjPnu8Ho5FmyJUZG9FbjYGTytXKVaT2KgS8p6ndPldCz
	0u6z5HxYey6diYHR2sc/Ik1v/VPpiraIpcrFUBd2MkNSa+y0vMAOpYj04Q==
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr41628856eec.7.1798780737586;
        Thu, 31 Dec 2026 21:18:57 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm83451201eec.29.2026.12.31.21.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:18:57 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	zhoumin <teczm@foxmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Arjan van de Ven <arjan@linux.intel.com>,
	Ming Lei <ming.lei@canonical.com>
Cc: driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v2 1/2] async: Introduce async_schedule_domain_nocall()
Date: Fri,  1 Jan 2027 10:48:36 +0530
Message-ID: <20270101051837.150966-2-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
References: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In preparation for subsequent changes, introduce a specialized variant
of async_schedule_domain() that will not invoke the argument function
synchronously when it cannot be scheduled for asynchronous execution.

The new function, async_schedule_dev_nocall(), will be used for fixing
possible deadlocks in the system-wide power management core code.

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 include/linux/async.h |  2 ++
 kernel/async.c        | 28 ++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/include/linux/async.h b/include/linux/async.h
index 19b778d08600..f5b3a537b3c9 100644
--- a/include/linux/async.h
+++ b/include/linux/async.h
@@ -91,6 +91,8 @@ async_schedule_dev(async_func_t func, struct device *dev)
 }

 bool async_schedule_dev_nocall(async_func_t func, struct device *dev);
+bool async_schedule_domain_nocall(async_func_t func, void *data,
+				  struct async_domain *domain);

 /**
  * async_schedule_dev_domain - A device specific version of async_schedule_domain
diff --git a/kernel/async.c b/kernel/async.c
index e8862c39344b..6abfe6d977fa 100644
--- a/kernel/async.c
+++ b/kernel/async.c
@@ -268,6 +268,34 @@ bool async_schedule_dev_nocall(async_func_t func, struct device *dev)
 	return true;
 }

+/**
+ * async_schedule_domain_nocall - A simplified variant of async_schedule_domain
+ * @func: function to execute asynchronously
+ * @data: data pointer to pass to the function
+ * @domain: the domain
+ *
+ * If the asynchronous execution of @func is scheduled successfully, return
+ * true. Otherwise, do nothing and return false, unlike async_schedule_domain()
+ * that will run the function synchronously then.
+ */
+bool async_schedule_domain_nocall(async_func_t func, void *data,
+				  struct async_domain *domain)
+{
+	struct async_entry *entry;
+
+	entry = kzalloc_obj(struct async_entry, GFP_ATOMIC);
+
+	/* Give up if there is no memory or too much work. */
+	if (!entry || atomic_read(&entry_count) > MAX_WORK) {
+		kfree(entry);
+		return false;
+	}
+
+	__async_schedule_node_domain(func, data, NUMA_NO_NODE, domain, entry);
+	return true;
+}
+EXPORT_SYMBOL_GPL(async_schedule_domain_nocall);
+
 /**
  * async_synchronize_full - synchronize all asynchronous function calls
  *
--
2.56.1

