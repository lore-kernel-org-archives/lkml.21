Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243443;
	b=emmURqOzyPc1U/1M4EXa5ab92qmy+DbIRekOPOELBjJwh0pIqILqyphMI5CVDfstOUqP
	 Cy9PZL6eYSlomkTTxBs6wBmwEeG46Br2ynQEg9Ay+lKJgUcQ5tU7pkpU3AHQV/y4R8hpM
	 DWYkBDB4OHRwb2FFdCBecK/5uA9weHv7jQsmYLQcIyaYE18Q/zouWT9F6J5Zfr1aN0evB
	 76fkQUQkKa9XlWqPN7I4ff3uS4WygFRvL7PCxX/BrcT4X5/WZxMXhfiI4WdrDkYRnSBld
	 cLoNT8is6MCt+6yRzGhQ06Gr42GHTFpZkKAmuD9XkCTBXwdBE04l756W2oZdFI557tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5JwePI8HBAyCQbgs6qZaY2gmJa5/b4OrFDXXlU5Atwc=;
	b=hmxIW8HoDZz3M6SFYoy82uXN+6RTYWB9uB/c2Lk29QicmgsnolgBB+5XyjKpFfkFGWr2
	 7P2atWG7Jw5vFRERlHjy7XwaQCUUc0l1tEbNYsDsYUaWmguEO2Ajd+QNkywi23ej62n3I
	 ZsjctvC3L9YLAn+LariOktk2RTZI/jWeE74Ll2aQk7vRmixzMKvpZF03APfPXV8CxHKFi
	 Tyk//fsTGntEABztBXKomx7dcD6NWgvScYYhxJ3/ihqkswyJP6C+8uL1YmM9dD6hfrRRA
	 mVgh0yBTsqsiWDUwLGMTrYU4PR6q75MK9yc06sqWpQFUyW6rYBhoc4p61lpPqcw2S2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HOlsujK9;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710F8606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710F8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HOlsujK9
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so3888875e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797243441; x=1797848241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5JwePI8HBAyCQbgs6qZaY2gmJa5/b4OrFDXXlU5Atwc=;
        b=HOlsujK9ViKYD+xDKUzf1f5Qe8IZZ8U3ynCaUW3NelC5AGB9jOHQLJWm9d/DFWZvj/
         CFGHRoF/NG0co/+ZPcGyPCUTFsqAZ3CY04iDMkSCh5KCHe4MYxFEf5uMkIBQIP5ApaL5
         fVJX/xlamgIIdM+kBSzZHaTqc/afMdcfAY/mQ7V2dTHPEy7wHNlRT8dRN3fB5+LtM7fv
         tG24x6LmTwZjunwfs4Lh9zKHa3kQiPf4R3Vb1+ppXmvEfFK3Ec8NDm2ijDr0vdE4X9zD
         cJ8E2YzbJ+JH2s13OHKxv4ovWkgmdvTtpTKlf49E4JfGMZmQq6oBTdGgrhIPHdErWu8X
         qqPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243441; x=1797848241;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5JwePI8HBAyCQbgs6qZaY2gmJa5/b4OrFDXXlU5Atwc=;
        b=jubSxWEfVCgcI/7h0Bb0o3pbFTWnMWqktnGkJp2sfQD+h4tISu+0wejJI5lN3C7+m+
         4uW7DnRpxNwjNMf2lh8K0Pu3k+PhLmD0cQq7rnoEeqa40eT14LNyEwwOoJeGq9buArhu
         +LkcKK7a07otjm1+ysHt4PcFsc0U/qwot8AMYnOlU2sXC+jpxt3d7LFNjC2JOoMtc2Ly
         YagEBKM1JR/WePG0hoIPalpzUhB5qQIu0T7DAWnxO5CuI8o98EGueJPYi9LcIUYwqqlm
         Yvc8d3pBphrWY6AYcLVTdadtcXKbKNrjhOV0YIDe16VmzP3WD3bwvWDA9VEjoxgUTavI
         BYxA==
X-Forwarded-Encrypted: i=1; AL+hErGq4rrBZYyMjRnPeZ/PjmFxrYlXEcoV3+w0lOOWkpKxXkWW9Gudj571GZyTl1c4u0O/LxnAJsmBJbOe9JM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/S3CabKTabGiqMo5BV5P6U+teiw66XAiwoNlh7UliyOub26QVO
	JLloxeSEwonocJ+fQnInsYP7A7eyGRxRcpQM32XTsqCzIn53/l2s2kBudyLA/O2mxeg=
X-Gm-Gg: AZFdTZceDwJwRUeXS9I51Qqd2MVAa/6PaD5XWM4d87WcaN+hm8YsfZtR2YoVPg7vpNm
	egN1QozUpM+jUrIMJBctHSQ3CSfJRHjts6jH5GwUZCGbiY5y7N73sGXAc+UEVLA5m8vrkUaKwNt
	GHmQ8qXD5jGX+WGVmUUF94msbJtGyg7YNFCW6mvIVZiVJTyUZwcM6FHWO+fJWpjZuEKQmgGZ1Ug
	2eXnwC7dEY/2fYwhUPpbRF0xAXz0FWdOAmk8OWsmx4GKKQCpSW1blPmxfgTQY3GyDIx/oFbzRug
	HfSq22EkXh+34lbznYpzzyvGBexlxkhUHp5lx+Haw547VFS17PYNv1jmYyzPvON6hw69OVZPu00
	79mXKXrWpvUAzBddzej6l/6bxOZwjPAScHUpSxEeXtV1jOr8PWF8m31jd1LJ+BVDxGQj3EBFYMs
	TL6cFTFRxnNQ4obz82As0rJ05n/yeYUQf/Tm9G8MXPXSOZuUn9Y/ADkgGy5M6Awlxrta3jMDOUs
	6QyHRWoyy7zDovpJjcs2+wBtkDPqIhh23JOgy1rBmeBTegMnDMA5Thqo+65R1Kyn3XYuwHvmZ24
	pRp8YXapGCBSrViDQVCTzR5uGUU1HdR3fl6jTjEROmFoGKOIbfJm8uhXT6T4IIg9nA==
X-Received: by 2002:a05:600c:c093:b0:4bc:9068:fc57 with SMTP id 5b1f17b1804b1-4bc9068fe53mr61960765e9.14.1797243440456;
        Mon, 14 Dec 2026 02:17:20 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm258291135e9.2.2026.12.14.02.17.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:17:20 -0800 (PST)
Message-ID: <2e258f4c-adef-4f4d-bd85-75e6510dee0b@suse.com>
Date: Mon, 14 Dec 2026 11:17:19 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] module: drain external refs before freeing a
 failed-init module
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: mcgrof@kernel.org, da.gomez@kernel.org, samitolvanen@google.com,
 atomlin@atomlin.com, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org,
 pasic@linux.ibm.com, wintera@linux.ibm.com
References: <20261207114202.3068-1-mjambigi@linux.ibm.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261207114202.3068-1-mjambigi@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 12:42 PM, Mahanta Jambigi wrote:
> When a module's __init makes it externally reachable and a later __init
> step fails, do_init_module() frees the module while callers that entered
> through that interface and called try_module_get() may still be running
> module code. The normal unload path in try_stop_module() refuses to
> proceed while references are held; the init-failure path has no such
> check.
> 
> Drop the base reference and wait for the remaining ones to be put before
> the GOING teardown and free_module() run, as the unload path does; a
> getter that raced the state change is either counted and waited for, or
> finds a zero count. If references have to be drained, idempotent loads
> of the failed module are released before the wait, so only the loading
> task is delayed.
> 
> The base reference is dropped with atomic_dec_if_positive(), so a buggy
> init that put more references than it took leaves the count at zero
> instead of underflowing it; a getter then cannot revive the module. The
> drain reads the count with acquire ordering, pairing with the fully
> ordered module_put(), so the teardown that follows cannot miss a
> reference holder's earlier work.
> 
> The wait is not interruptible and has no timeout. It sleeps idle and
> freezable, so it neither contributes to the load average nor blocks
> system suspend, and it polls once a second. A reference that is never
> put keeps the module in MODULE_STATE_GOING and the loading task waiting;
> after 10 seconds the loader warns once with the remaining count and
> keeps waiting. A module that loads successfully and then leaks a
> reference like this cannot be unloaded either, where rmmod returns
> -EWOULDBLOCK. A dependent load waiting for a symbol from the failed
> module does not wait indefinitely: resolve_symbol_wait() gives up after
> 30 seconds, so a long drain shows up as that error.
> 
> The missing check predates the git history, so there is no Fixes: tag.
> 
> Link: https://lore.kernel.org/linux-modules/85cb4573-32dd-44fd-a034-12372a362aa0@linux.ibm.com/
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> [...]
> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 34e0204ea37c..5ae04d9977fc 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -29,6 +29,7 @@
>  #include <linux/rcupdate.h>
>  #include <linux/capability.h>
>  #include <linux/cpu.h>
> +#include <linux/jiffies.h>
>  #include <linux/moduleparam.h>
>  #include <linux/errno.h>
>  #include <linux/err.h>
> @@ -3095,13 +3096,17 @@ void flush_module_init_free_work(void)
>  static bool async_probe;
>  module_param(async_probe, bool, 0644);
>  
> +struct idempotent;
> +
> +static int idempotent_complete(struct idempotent *u, int ret);
> +

The module loader code is generally organized to avoid forward
declarations. A patch can be added to move the idempotent logic (struct
idempotent, idem_hash, idem_lock, idempotent(), idempotent_complete(),
idempotent_wait_for_completion()) earlier in the file, before
do_init_module().

>  /*
>   * This is where the real work happens.
>   *
>   * Keep it uninlined to provide a reliable breakpoint target, e.g. for the gdb
>   * helper command 'lx-symbols'.
>   */
> -static noinline int do_init_module(struct module *mod)
> +static noinline int do_init_module(struct module *mod, struct idempotent *idem)

Since the idempotent instance is now propagated down to
do_init_module(), I think it would be better to make it a regular member
of the load_info struct, which is normally used to track temporary data
that needs to be passed around while loading a module. However, this
could be done later.

>  {
>  	int ret = 0;
>  	struct mod_initfree *freeinit;
> @@ -3229,6 +3234,58 @@ static noinline int do_init_module(struct module *mod)
>  	mod->state = MODULE_STATE_GOING;
>  	synchronize_rcu();
>  	module_put(mod);
> +
> +#ifdef CONFIG_MODULE_UNLOAD
> +	/*
> +	 * The state change refuses new references. Dropping the base
> +	 * reference lets the count reach zero, so a getter that raced the
> +	 * state change is either counted and waited for here, or finds
> +	 * zero. Wait for the remaining references to go before the GOING
> +	 * teardown, which assumes that no reference is held, as
> +	 * try_stop_module() guarantees on the unload path. Until then
> +	 * module_refcount() reports one less than the references held.
> +	 *
> +	 * module_put() can run under a raw spinlock with interrupts
> +	 * disabled, so a regular wait queue cannot be used and the rare
> +	 * failure path should not add a wake-up to that hot path. Poll the
> +	 * count instead, and warn once if a reference is still held after
> +	 * 10 seconds.
> +	 *
> +	 * dec_if_positive keeps the count from underflowing if a buggy
> +	 * init dropped more references than it took; a count of zero then
> +	 * stays zero and no getter can revive the module. The sleep below
> +	 * is idle and freezable, so it neither contributes to the load
> +	 * average nor blocks system suspend, and it polls once a second.
> +	 */
> +	if (atomic_dec_if_positive(&mod->refcnt) > 0) {
> +		unsigned long start = jiffies;
> +		unsigned long warn_at = start + msecs_to_jiffies(10 * 1000);
> +		unsigned long delay = msecs_to_jiffies(1000);
> +		bool warned = false;
> +		int refs;
> +
> +		/*
> +		 * Release idempotent loads before waiting, so a failed init
> +		 * delays only the task that ran it.
> +		 */
> +		if (idem)
> +			idempotent_complete(idem, ret);
> +
> +		while ((refs = atomic_read_acquire(&mod->refcnt)) > 0) {
> +			if (!warned && time_after(jiffies, warn_at)) {
> +				pr_warn("%s: init failed but %d reference(s) are still held after 10s\n",
> +					mod->name, refs);
> +				warned = true;
> +			}
> +			set_current_state(TASK_IDLE | TASK_FREEZABLE);
> +			schedule_timeout(delay);
> +			__set_current_state(TASK_RUNNING);
> +		}
> +		if (warned)
> +			pr_info("%s: init failed, references drained after %lu s\n",
> +				mod->name, (jiffies - start) / HZ);
> +	}
> +#endif

The new wait logic can be moved into a separate function, since
do_init_module() is already quite long.

The code shouldn't depend on CONFIG_MODULE_UNLOAD. Otherwise, the
use-after-free would remain present in builds with
CONFIG_MODULE_UNLOAD=n. Instead, a preparatory patch should be added to
make minimal reference tracking available in this configuration as well.

As mentioned previously, I don't think polling for module::refcnt to
drop to 0 is the best approach. The task can be made to sleep properly
and be woken up by module_put() when the refcnt goes to 0. This was
already implemented using a waitqueue in v2. However, the issue was that
module_put() can be called in atomic context, where wake_up_all() is not
allowed on PREEMPT_RT since the waitqueue lock can sleep. Instead of
going back to polling, this can be addressed by scheduling a work item
to make the wake_up_all() call. Alternatively, the approach in v1 with
a per-module completion could be reconsidered, as the single-waiter
complete() is ok in atomic context.

It would be good to add a comment explaining that this logic is a last
resort to prevent things from going wrong. Ideally, when a failed init
runs its unwind path and unregisters from a specific subsystem, that
subsystem should ensure that the module is no longer referenced by any
in-flight operations. It has more control over the situation and can,
for instance, cancel these operations. The module loader cannot do
anything smarter than wait.

The code properly signals waiters on idempotent finit_module() loads.
However, it should also handle duplicate init_module() loads by waking
up waiters on module_wq. I realize that Sashiko found some issues with
this, but they should be worked out.

>  	blocking_notifier_call_chain(&module_notify_list,
>  				     MODULE_STATE_GOING, mod);
>  	klp_module_going(mod);
> @@ -3450,7 +3507,7 @@ static int early_mod_check(struct load_info *info, int flags)
>   * zero, and we rely on this for optional sections.
>   */
>  static int load_module(struct load_info *info, const char __user *uargs,
> -		       int flags)
> +		       int flags, struct idempotent *idem)
>  {
>  	struct module *mod;
>  	bool module_allocated = false;
> @@ -3610,7 +3667,7 @@ static int load_module(struct load_info *info, const char __user *uargs,
>  	/* Done! */
>  	trace_module_load(mod);
>  
> -	return do_init_module(mod);
> +	return do_init_module(mod, idem);
>  
>   livepatch_cleanup:
>  	if (is_livepatch_module(mod))
> @@ -3687,7 +3744,7 @@ SYSCALL_DEFINE3(init_module, void __user *, umod,
>  		return err;
>  	}
>  
> -	return load_module(&info, uargs, 0);
> +	return load_module(&info, uargs, 0, NULL);
>  }
>  
>  struct idempotent {
> @@ -3695,6 +3752,7 @@ struct idempotent {
>  	struct hlist_node entry;
>  	struct completion complete;
>  	int ret;
> +	bool completed;

idempotent_complete() also calls complete() on its own
idempotent::complete instance. The function can therefore use
completion_done(&u->complete) to detect whether it has already been
called, instead of tracking this separately with idempotent::completed.


I'm attaching a slightly updated patch with some of my proposed changes.

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c..3f541ef0f99f 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -61,6 +61,9 @@
 #include <linux/debugfs.h>
 #include <linux/execmem.h>
 #include <linux/error-injection.h>
+#include <linux/jiffies.h>
+#include <linux/timer.h>
+#include <linux/workqueue.h>
 #include <uapi/linux/module.h>
 #include "internal.h"
 
@@ -960,6 +963,15 @@ bool try_module_get(struct module *module)
 }
 EXPORT_SYMBOL(try_module_get);
 
+static DECLARE_WAIT_QUEUE_HEAD(module_ref_wq);
+
+static void module_ref_wake(struct work_struct *work)
+{
+	wake_up_all(&module_ref_wq);
+}
+
+static DECLARE_WORK(module_ref_wake_work, module_ref_wake);
+
 void module_put(struct module *module)
 {
 	int ret;
@@ -968,6 +980,16 @@ void module_put(struct module *module)
 		ret = atomic_dec_if_positive(&module->refcnt);
 		WARN_ON(ret < 0);	/* Failed to put refcount */
 		trace_module_put(module, _RET_IP_);
+
+		/*
+		 * If this was the last reference, wake up the task in
+		 * drain_module_refs() that may be waiting after a failed init.
+		 * The wakeup is deferred to a workqueue because module_put()
+		 * can be called in atomic context, where wake_up_all() is not
+		 * allowed on PREEMPT_RT since the waitqueue lock can sleep.
+		 */
+		if (unlikely(ret == 0 && waitqueue_active(&module_ref_wq)))
+			schedule_work(&module_ref_wake_work);
 	}
 }
 EXPORT_SYMBOL(module_put);
@@ -3095,13 +3117,79 @@ void flush_module_init_free_work(void)
 static bool async_probe;
 module_param(async_probe, bool, 0644);
 
+struct idempotent;
+
+static int idempotent_complete(struct idempotent *u, int ret);
+
+struct module_ref_warn {
+	struct timer_list timer;
+	struct module *mod;
+	bool warned;
+};
+
+static void module_ref_warn(struct timer_list *timer)
+{
+	struct module_ref_warn *warn = timer_container_of(warn, timer, timer);
+	int refs = atomic_read(&warn->mod->refcnt);
+
+	if (refs > 0) {
+		pr_warn("%s: init failed but %d reference(s) are still held after 10s\n",
+			warn->mod->name, refs);
+		warn->warned = true;
+	}
+}
+
+/*
+ * Wait for any remaining references to be dropped after a module's init
+ * function fails.
+ *
+ * During initialization, a module can register itself with various subsystems,
+ * which may in turn take references on it. This is normally fine and is
+ * optimized for the happy path. The problem occurs if the init function fails
+ * and the module must be freed. Ideally, unwinding the init should also drop
+ * all acquired references. An individual module has better control over how to
+ * wait for its references to be dropped, cancel pending work, etc. However, as
+ * a general mechanism, the module loader also waits for all references to be
+ * dropped. This prevents a use-after-free that would occur if the module were
+ * freed while still in use elsewhere in the kernel.
+ */
+static void drain_module_refs(struct module *mod, struct idempotent *idem,
+			      int ret)
+{
+	struct module_ref_warn warn = { .mod = mod };
+	unsigned long start = jiffies;
+	int refs;
+
+	/* Drop MODULE_REF_BASE (=1). */
+	refs = atomic_dec_if_positive(&mod->refcnt);
+	if (WARN_ON(refs < 0) || refs == 0)
+		return;
+
+	/* Notify idempotent loads of the result so they don't have to wait. */
+	if (idem)
+		idempotent_complete(idem, ret);
+
+	/* Log a warning if the wait exceeds 10 seconds. */
+	timer_setup_on_stack(&warn.timer, module_ref_warn, 0);
+	mod_timer(&warn.timer, jiffies + 10 * HZ);
+
+	/* Wait for module_put() to wake us when the refcount reaches 0. */
+	wait_event_state(module_ref_wq, atomic_read_acquire(&mod->refcnt) == 0,
+			 (TASK_IDLE | TASK_FREEZABLE));
+	timer_delete_sync(&warn.timer);
+	timer_destroy_on_stack(&warn.timer);
+	if (warn.warned)
+		pr_info("%s: init failed, references drained after %lu s\n",
+			mod->name, (jiffies - start) / HZ);
+}
+
 /*
  * This is where the real work happens.
  *
  * Keep it uninlined to provide a reliable breakpoint target, e.g. for the gdb
  * helper command 'lx-symbols'.
  */
-static noinline int do_init_module(struct module *mod)
+static noinline int do_init_module(struct module *mod, struct idempotent *idem)
 {
 	int ret = 0;
 	struct mod_initfree *freeinit;
@@ -3229,6 +3317,8 @@ static noinline int do_init_module(struct module *mod)
 	mod->state = MODULE_STATE_GOING;
 	synchronize_rcu();
 	module_put(mod);
+	drain_module_refs(mod, idem, ret);
+
 	blocking_notifier_call_chain(&module_notify_list,
 				     MODULE_STATE_GOING, mod);
 	klp_module_going(mod);
@@ -3450,7 +3540,7 @@ static int early_mod_check(struct load_info *info, int flags)
  * zero, and we rely on this for optional sections.
  */
 static int load_module(struct load_info *info, const char __user *uargs,
-		       int flags)
+		       int flags, struct idempotent *idem)
 {
 	struct module *mod;
 	bool module_allocated = false;
@@ -3610,7 +3700,7 @@ static int load_module(struct load_info *info, const char __user *uargs,
 	/* Done! */
 	trace_module_load(mod);
 
-	return do_init_module(mod);
+	return do_init_module(mod, idem);
 
  livepatch_cleanup:
 	if (is_livepatch_module(mod))
@@ -3687,7 +3777,7 @@ SYSCALL_DEFINE3(init_module, void __user *, umod,
 		return err;
 	}
 
-	return load_module(&info, uargs, 0);
+	return load_module(&info, uargs, 0, NULL);
 }
 
 struct idempotent {
@@ -3731,6 +3821,9 @@ static bool idempotent(struct idempotent *u, const void *cookie)
  * up completing the operation. We now need to walk the list,
  * remove everybody - which includes ourselves - fill in the return
  * value, and then complete the operation.
+ *
+ * Only the first call for a request walks the list, so entries of a
+ * newer request for the same file are left alone.
  */
 static int idempotent_complete(struct idempotent *u, int ret)
 {
@@ -3740,6 +3833,9 @@ static int idempotent_complete(struct idempotent *u, int ret)
 	struct hlist_node *next;
 	struct idempotent *pos;
 
+	if (completion_done(&u->complete))
+		return ret;
+
 	spin_lock(&idem_lock);
 	hlist_for_each_entry_safe(pos, next, head, entry) {
 		if (pos->cookie != cookie)
@@ -3774,7 +3870,8 @@ static int idempotent_wait_for_completion(struct idempotent *u)
 	return u->ret;
 }
 
-static int init_module_from_file(struct file *f, const char __user * uargs, int flags)
+static int init_module_from_file(struct file *f, const char __user *uargs, int flags,
+				 struct idempotent *idem)
 {
 	bool compressed = !!(flags & MODULE_INIT_COMPRESSED_FILE);
 	struct load_info info = { };
@@ -3810,7 +3907,7 @@ static int init_module_from_file(struct file *f, const char __user * uargs, int
 		info.len = len;
 	}
 
-	return load_module(&info, uargs, flags);
+	return load_module(&info, uargs, flags, idem);
 }
 
 static int idempotent_init_module(struct file *f, const char __user * uargs, int flags)
@@ -3822,7 +3919,7 @@ static int idempotent_init_module(struct file *f, const char __user * uargs, int
 
 	/* Are we the winners of the race and get to do this? */
 	if (!idempotent(&idem, file_inode(f))) {
-		int ret = init_module_from_file(f, uargs, flags);
+		int ret = init_module_from_file(f, uargs, flags, &idem);
 		return idempotent_complete(&idem, ret);
 	}
 
